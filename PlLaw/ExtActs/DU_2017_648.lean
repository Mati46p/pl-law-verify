import PlLaw.Ext

/-! DU/2017/648: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_648
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1991/350"⟩, ⟨15, "DU/1992/86"⟩, ⟨16, "DU/1997/926"⟩, ⟨17, "DU/2018/723"⟩, ⟨22, "DU/2016/1947"⟩, ⟨51, "DU/2019/125"⟩, ⟨187, "DU/2016/1947"⟩, ⟨227, "DU/1997/939"⟩, ⟨228, "DU/1997/939"⟩, ⟨305, "DU/1964/93"⟩, ⟨325, "DU/2015/1844"⟩, ⟨363, "DU/1994/591"⟩, ⟨424, "DU/2011/1175"⟩, ⟨426, "DU/2004/1546"⟩, ⟨434, "DU/2005/565"⟩, ⟨472, "DU/2005/565"⟩, ⟨677, "DU/2011/1175"⟩, ⟨712, "DU/1964/93"⟩, ⟨868, "DU/2020/2320"⟩, ⟨955, "DU/2019/2200"⟩, ⟨1004, "DU/2019/2200"⟩, ⟨1034, "DU/2005/565"⟩, ⟨1060, "DU/2005/565"⟩, ⟨1147, "DU/1960/168"⟩, ⟨1198, "DU/2024/1685"⟩, ⟨1207, "DU/1991/350"⟩, ⟨1208, "DU/1997/926"⟩, ⟨1209, "DU/2015/1712"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_648
