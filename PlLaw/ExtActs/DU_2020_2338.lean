import PlLaw.Ext

/-! DU/2020/2338: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2338
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1430" => .uchylony
  | "DU/2020/1463" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/470" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1747"⟩, ⟨0, "DU/2018/2161"⟩, ⟨42, "DU/2020/471"⟩, ⟨42, "DU/2020/1087"⟩, ⟨42, "DU/1985/60"⟩, ⟨43, "DU/1991/444"⟩, ⟨44, "DU/2020/1378"⟩, ⟨44, "DU/2020/1565"⟩, ⟨44, "DU/2020/2127"⟩, ⟨44, "DU/2001/627"⟩, ⟨45, "DU/2019/1123"⟩, ⟨45, "DU/2020/875"⟩, ⟨45, "DU/2020/1565"⟩, ⟨45, "DU/2020/1747"⟩, ⟨46, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1430"⟩, ⟨42, "DU/2020/470"⟩, ⟨43, "DU/2020/1463"⟩, ⟨44, "DU/2020/1219"⟩, ⟨46, "DU/2020/1842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2338
