import PlLaw.Ext

/-! DU/2023/1285: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1285
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/2759" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/312" => .uchylony
  | "DU/2024/653" => .obowiazujacy
  | "DU/2024/977" => .uchylony
  | "DU/2024/979" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1285"⟩, ⟨0, "DU/2024/653"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2023/1285"⟩, ⟨3, "DU/2024/653"⟩, ⟨19, "DU/2023/1615"⟩, ⟨19, "DU/2023/1890"⟩, ⟨19, "DU/2023/1933"⟩, ⟨19, "DU/2024/653"⟩, ⟨19, "DU/1964/93"⟩, ⟨25, "DU/2014/827"⟩, ⟨101, "DU/1964/93"⟩, ⟨110, "DU/1964/93"⟩, ⟨215, "DU/2018/646"⟩, ⟨237, "DU/1997/553"⟩, ⟨238, "DU/1997/553"⟩, ⟨249, "DU/2018/646"⟩, ⟨255, "DU/1997/769"⟩, ⟨260, "DU/2001/25"⟩, ⟨268, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2023/1610"⟩, ⟨25, "DU/2023/2759"⟩, ⟨215, "DU/2024/236"⟩, ⟨255, "DU/2024/979"⟩, ⟨260, "DU/2024/312"⟩, ⟨268, "DU/2024/977"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1285
