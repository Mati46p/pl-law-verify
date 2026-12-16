import PlLaw.Ext

/-! DU/2022/2375: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2375
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2015/397" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2004/880"⟩, ⟨5, "DU/2004/880"⟩, ⟨6, "DU/2021/1718"⟩, ⟨15, "DU/2021/36"⟩, ⟨17, "DU/2004/880"⟩, ⟨35, "DU/2004/880"⟩, ⟨36, "DU/2004/880"⟩, ⟨38, "DU/2002/1204"⟩, ⟨49, "DU/2015/397"⟩, ⟨52, "DU/2002/1204"⟩, ⟨70, "DU/2002/1204"⟩, ⟨80, "DU/2002/1204"⟩, ⟨85, "DU/2002/1204"⟩, ⟨87, "DU/1960/168"⟩, ⟨90, "DU/1997/724"⟩, ⟨90, "DU/2004/880"⟩, ⟨94, "DU/2004/880"⟩, ⟨94, "DU/1997/724"⟩, ⟨110, "DU/2004/880"⟩, ⟨126, "DU/2004/880"⟩, ⟨131, "DU/2004/880"⟩, ⟨134, "DU/1997/724"⟩, ⟨143, "DU/2002/1204"⟩, ⟨145, "DU/2004/880"⟩, ⟨147, "DU/1997/724"⟩, ⟨147, "DU/2021/1718"⟩, ⟨148, "DU/1997/553"⟩, ⟨148, "DU/1997/724"⟩, ⟨153, "DU/2004/880"⟩, ⟨154, "DU/2021/1718"⟩, ⟨160, "DU/2004/880"⟩, ⟨163, "DU/1997/724"⟩, ⟨166, "DU/2004/880"⟩, ⟨171, "DU/1991/27"⟩, ⟨172, "DU/1997/724"⟩, ⟨189, "DU/2005/114"⟩, ⟨190, "DU/2004/880"⟩, ⟨191, "DU/1974/141"⟩, ⟨197, "DU/1997/724"⟩, ⟨216, "DU/1997/724"⟩, ⟨240, "DU/2011/1092"⟩, ⟨248, "DU/2001/1148"⟩, ⟨279, "DU/2025/1807"⟩, ⟨299, "DU/2025/1795"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2375
