import PlLaw.Ext

/-! DU/2001/761: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_761
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/563" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2017/116" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2129" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/83" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2018/1669"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/761"⟩, ⟨1, "DU/2018/1669"⟩, ⟨30, "DU/2018/2161"⟩, ⟨30, "DU/2019/83"⟩, ⟨30, "DU/2019/125"⟩, ⟨30, "DU/1991/444"⟩, ⟨48, "DU/1991/444"⟩, ⟨50, "DU/2001/811"⟩, ⟨50, "DU/2002/253"⟩, ⟨51, "DU/1960/168"⟩, ⟨71, "DU/2018/1668"⟩, ⟨115, "DU/2019/730"⟩, ⟨115, "DU/2019/848"⟩, ⟨115, "DU/2005/565"⟩, ⟨211, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2017/116"⟩, ⟨30, "DU/2018/2129"⟩, ⟨50, "DU/2001/563"⟩, ⟨50, "DU/1995/724"⟩, ⟨115, "DU/2019/700"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_761
