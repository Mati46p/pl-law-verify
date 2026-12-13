import PlLaw.Ext

/-! DU/2023/1193: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1193
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/186" => .uchylony
  | "DU/2022/2201" => .uchylony
  | "DU/2022/2483" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/645" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2707"⟩, ⟨0, "DU/2023/760"⟩, ⟨0, "DU/1994/627"⟩, ⟨21, "DU/1966/151"⟩, ⟨27, "DU/2023/760"⟩, ⟨27, "DU/1985/60"⟩, ⟨33, "DU/1994/627"⟩, ⟨47, "DU/1994/627"⟩, ⟨67, "DU/2023/919"⟩, ⟨67, "DU/2023/1053"⟩, ⟨67, "DU/2023/1088"⟩, ⟨67, "DU/2023/1123"⟩, ⟨67, "DU/1997/602"⟩, ⟨70, "DU/1994/627"⟩, ⟨71, "DU/1997/926"⟩, ⟨71, "DU/1994/627"⟩, ⟨72, "DU/2023/760"⟩, ⟨72, "DU/2023/919"⟩, ⟨72, "DU/2023/1123"⟩, ⟨72, "DU/2001/1371"⟩, ⟨78, "DU/1994/627"⟩, ⟨82, "DU/2016/1947"⟩, ⟨88, "DU/2021/1005"⟩, ⟨91, "DU/2016/781"⟩, ⟨93, "DU/2023/760"⟩, ⟨93, "DU/1985/60"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2483"⟩, ⟨21, "DU/2022/479"⟩, ⟨27, "DU/2023/645"⟩, ⟨67, "DU/2023/1047"⟩, ⟨71, "DU/2022/2651"⟩, ⟨72, "DU/2022/2201"⟩, ⟨82, "DU/2023/615"⟩, ⟨91, "DU/2021/186"⟩, ⟨93, "DU/2023/645"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1193
