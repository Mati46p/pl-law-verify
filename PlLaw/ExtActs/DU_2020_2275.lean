import PlLaw.Ext

/-! DU/2020/2275: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2275
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/177" => .uchylony
  | "DU/2009/100" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2019/1528" => .uchylony
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2113" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2157" => .obowiazujacy
  | "DU/2020/2255" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/711" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1655"⟩, ⟨0, "DU/2019/2020"⟩, ⟨0, "DU/2016/1920"⟩, ⟨26, "DU/2019/2019"⟩, ⟨26, "DU/2020/288"⟩, ⟨26, "DU/2020/1492"⟩, ⟨26, "DU/2020/1517"⟩, ⟨226, "DU/2009/100"⟩, ⟨227, "DU/2019/2020"⟩, ⟨227, "DU/2020/1086"⟩, ⟨238, "DU/2020/2112"⟩, ⟨238, "DU/2020/2113"⟩, ⟨238, "DU/2020/2123"⟩, ⟨238, "DU/2020/2157"⟩, ⟨238, "DU/2020/2255"⟩, ⟨238, "DU/2020/374"⟩, ⟨241, "DU/2019/2019"⟩, ⟨244, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1528"⟩, ⟨226, "DU/2020/711"⟩, ⟨238, "DU/2020/1842"⟩, ⟨239, "DU/2004/177"⟩, ⟨241, "DU/2004/177"⟩, ⟨242, "DU/2004/177"⟩, ⟨244, "DU/2004/177"⟩, ⟨245, "DU/2004/177"⟩, ⟨246, "DU/2004/177"⟩, ⟨247, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2275
