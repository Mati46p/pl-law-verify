import PlLaw.Ext

/-! DU/2007/427: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_427
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2138" => .uchylony
  | "DU/2022/2157" => .uchylony
  | "DU/2022/2422" => .uchylony
  | "DU/2022/2433" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2023/259" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/412"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/427"⟩, ⟨1, "DU/2023/412"⟩, ⟨32, "DU/1960/168"⟩, ⟨147, "DU/2022/2433"⟩, ⟨147, "DU/2022/2727"⟩, ⟨147, "DU/2023/412"⟩, ⟨147, "DU/2015/349"⟩, ⟨163, "DU/1960/168"⟩, ⟨170, "DU/1960/168"⟩, ⟨175, "DU/1960/168"⟩, ⟨177, "DU/1960/168"⟩, ⟨178, "DU/1960/168"⟩, ⟨182, "DU/1960/168"⟩, ⟨185, "DU/1960/168"⟩, ⟨189, "DU/2002/1270"⟩, ⟨198, "DU/1964/93"⟩, ⟨236, "DU/2022/2727"⟩, ⟨236, "DU/2023/412"⟩, ⟨236, "DU/2023/588"⟩, ⟨236, "DU/2008/634"⟩, ⟨257, "DU/2008/634"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2138"⟩, ⟨147, "DU/2022/2422"⟩, ⟨189, "DU/2023/259"⟩, ⟨236, "DU/2022/2157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_427
