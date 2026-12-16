import PlLaw.Ext

/-! DU/2021/36: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_36
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/145" => .uchylony
  | "DU/2004/872" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨57, "DU/1964/93"⟩, ⟨65, "DU/1964/93"⟩, ⟨195, "DU/1960/168"⟩, ⟨196, "DU/2002/1270"⟩, ⟨309, "DU/2018/1668"⟩, ⟨322, "DU/2005/565"⟩, ⟨412, "DU/2001/1148"⟩, ⟨428, "DU/2005/1399"⟩, ⟨428, "DU/2021/36"⟩, ⟨429, "DU/2015/266"⟩, ⟨429, "DU/2021/36"⟩, ⟨480, "DU/2009/1240"⟩, ⟨485, "DU/2015/266"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨413, "DU/2004/145"⟩, ⟨425, "DU/2004/872"⟩, ⟨481, "DU/2007/921"⟩, ⟨485, "DU/2004/145"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_36
