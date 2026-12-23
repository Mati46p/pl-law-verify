import PlLaw.Ext

/-! DU/2020/2255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/667" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1252" => .uchylony
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2011" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2113" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2157" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/2112"⟩, ⟨0, "DU/2020/2113"⟩, ⟨0, "DU/2020/2123"⟩, ⟨0, "DU/2020/2157"⟩, ⟨0, "DU/2020/374"⟩, ⟨71, "DU/1991/350"⟩, ⟨72, "DU/2020/568"⟩, ⟨72, "DU/2020/1086"⟩, ⟨72, "DU/2020/1339"⟩, ⟨72, "DU/2000/1321"⟩, ⟨75, "DU/2018/649"⟩, ⟨78, "DU/2019/1572"⟩, ⟨84, "DU/2019/1495"⟩, ⟨84, "DU/2020/568"⟩, ⟨84, "DU/2020/875"⟩, ⟨85, "DU/2020/568"⟩, ⟨86, "DU/2020/875"⟩, ⟨86, "DU/2020/1086"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1842"⟩, ⟨71, "DU/2020/1426"⟩, ⟨72, "DU/2019/667"⟩, ⟨75, "DU/2020/1252"⟩, ⟨78, "DU/2020/2011"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2255
