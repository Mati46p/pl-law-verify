import PlLaw.Ext

/-! DU/2002/1204: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1204
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2024/1221"⟩, ⟨22, "DU/2024/1221"⟩, ⟨32, "DU/1993/34"⟩, ⟨42, "DU/1994/83"⟩, ⟨42, "DU/2001/1402"⟩, ⟨42, "DU/2001/508"⟩, ⟨44, "DU/2015/1844"⟩, ⟨45, "DU/2004/1546"⟩, ⟨76, "DU/2018/646"⟩, ⟨114, "DU/1964/93"⟩, ⟨119, "DU/1964/93"⟩, ⟨120, "DU/1993/34"⟩, ⟨123, "DU/1960/168"⟩, ⟨152, "DU/2018/1668"⟩, ⟨285, "DU/2018/1000"⟩, ⟨331, "DU/2018/1000"⟩, ⟨401, "DU/1964/93"⟩, ⟨406, "DU/2005/565"⟩, ⟨418, "DU/2007/331"⟩, ⟨419, "DU/1964/93"⟩, ⟨449, "DU/2002/1069"⟩, ⟨497, "DU/1964/296"⟩, ⟨516, "DU/2020/2320"⟩, ⟨517, "DU/2018/646"⟩, ⟨520, "DU/1964/93"⟩, ⟨530, "DU/1964/296"⟩, ⟨532, "DU/1964/296"⟩, ⟨590, "DU/1966/151"⟩, ⟨592, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1204
