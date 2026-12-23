import PlLaw.Ext

/-! DU/1997/724: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_724
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2015/266"⟩, ⟨10, "DU/2018/646"⟩, ⟨10, "DU/2018/647"⟩, ⟨30, "DU/2015/266"⟩, ⟨49, "DU/2004/880"⟩, ⟨52, "DU/2021/1718"⟩, ⟨53, "DU/2021/1718"⟩, ⟨56, "DU/2015/266"⟩, ⟨79, "DU/2004/880"⟩, ⟨84, "DU/2022/2375"⟩, ⟨178, "DU/2025/1795"⟩, ⟨190, "DU/2021/36"⟩, ⟨191, "DU/2004/625"⟩, ⟨191, "DU/2021/36"⟩, ⟨203, "DU/2017/59"⟩, ⟨204, "DU/2017/59"⟩, ⟨205, "DU/1991/425"⟩, ⟨362, "DU/2025/1795"⟩, ⟨369, "DU/2015/266"⟩, ⟨371, "DU/2025/1795"⟩, ⟨381, "DU/2004/287"⟩, ⟨384, "DU/2018/646"⟩, ⟨424, "DU/2019/1123"⟩, ⟨461, "DU/1997/553"⟩, ⟨463, "DU/1997/557"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_724
