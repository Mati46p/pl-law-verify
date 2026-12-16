import PlLaw.Ext

/-! DU/1982/80: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_80
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1968/13" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1223" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1657" => .uchylony
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/260" => .obowiazujacy
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2023/225" => .uchylony
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/412"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1982/80"⟩, ⟨1, "DU/2023/412"⟩, ⟨8, "DU/2022/2337"⟩, ⟨8, "DU/2022/2339"⟩, ⟨8, "DU/2023/326"⟩, ⟨8, "DU/1964/93"⟩, ⟨32, "DU/1960/168"⟩, ⟨35, "DU/1998/872"⟩, ⟨37, "DU/2022/260"⟩, ⟨37, "DU/2004/1206"⟩, ⟨38, "DU/2023/412"⟩, ⟨38, "DU/2006/1658"⟩, ⟨173, "DU/1960/168"⟩, ⟨181, "DU/2008/1227"⟩, ⟨182, "DU/2008/1227"⟩, ⟨201, "DU/1960/168"⟩, ⟨209, "DU/1960/168"⟩, ⟨213, "DU/2022/2280"⟩, ⟨213, "DU/2022/2674"⟩, ⟨213, "DU/2022/2705"⟩, ⟨213, "DU/2022/2770"⟩, ⟨213, "DU/2023/605"⟩, ⟨213, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1223"⟩, ⟨8, "DU/2022/1360"⟩, ⟨38, "DU/2023/225"⟩, ⟨181, "DU/2022/1029"⟩, ⟨209, "DU/2023/775"⟩, ⟨213, "DU/2022/1657"⟩, ⟨221, "DU/1968/13"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_80
