import PlLaw.Ext

/-! DU/2022/1512: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1512
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2011/408" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/640" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1633" => .uchylony
  | "DU/2021/1933" => .uchylony
  | "DU/2022/1452" => .uchylony
  | "DU/2022/1459" => .obowiazujacy
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/408"⟩, ⟨17, "DU/1991/31"⟩, ⟨18, "DU/1991/350"⟩, ⟨19, "DU/2022/1459"⟩, ⟨19, "DU/2006/1592"⟩, ⟨20, "DU/2022/807"⟩, ⟨20, "DU/2022/872"⟩, ⟨20, "DU/2022/1459"⟩, ⟨20, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/640"⟩, ⟨17, "DU/2022/1452"⟩, ⟨18, "DU/2021/1128"⟩, ⟨19, "DU/2021/1633"⟩, ⟨20, "DU/2021/1933"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1512
