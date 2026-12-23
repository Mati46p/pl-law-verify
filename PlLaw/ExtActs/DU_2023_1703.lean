import PlLaw.Ext

/-! DU/2023/1703: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1703
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2018/1560"⟩, ⟨13, "DU/2024/1221"⟩, ⟨17, "DU/2024/1221"⟩, ⟨19, "DU/2018/1560"⟩, ⟨21, "DU/2024/1221"⟩, ⟨22, "DU/2024/1221"⟩, ⟨23, "DU/2024/1221"⟩, ⟨24, "DU/2024/1221"⟩, ⟨25, "DU/2024/1221"⟩, ⟨27, "DU/2024/1221"⟩, ⟨28, "DU/2024/1221"⟩, ⟨29, "DU/2024/1221"⟩, ⟨49, "DU/2018/1560"⟩, ⟨78, "DU/1960/168"⟩, ⟨108, "DU/1995/439"⟩, ⟨110, "DU/2018/646"⟩, ⟨113, "DU/1964/93"⟩, ⟨139, "DU/1960/168"⟩, ⟨152, "DU/2024/1221"⟩, ⟨173, "DU/2024/1221"⟩, ⟨183, "DU/2005/1538"⟩, ⟨201, "DU/2024/1221"⟩, ⟨218, "DU/2024/1221"⟩, ⟨252, "DU/1960/168"⟩, ⟨256, "DU/2024/1221"⟩, ⟨257, "DU/2002/1204"⟩, ⟨264, "DU/1960/168"⟩, ⟨273, "DU/2024/1221"⟩, ⟨279, "DU/2024/1221"⟩, ⟨304, "DU/2024/1221"⟩, ⟨308, "DU/1998/1118"⟩, ⟨309, "DU/1998/1118"⟩, ⟨362, "DU/1995/439"⟩, ⟨365, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1703
