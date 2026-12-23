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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2004/880"⟩, ⟨5, "DU/2004/880"⟩, ⟨6, "DU/2021/1718"⟩, ⟨15, "DU/2021/36"⟩, ⟨17, "DU/2004/880"⟩, ⟨36, "DU/2004/880"⟩, ⟨38, "DU/2004/880"⟩, ⟨40, "DU/2002/1204"⟩, ⟨52, "DU/2015/397"⟩, ⟨55, "DU/2002/1204"⟩, ⟨74, "DU/2002/1204"⟩, ⟨83, "DU/2002/1204"⟩, ⟨85, "DU/2002/1204"⟩, ⟨90, "DU/2002/1204"⟩, ⟨91, "DU/1960/168"⟩, ⟨94, "DU/1997/724"⟩, ⟨94, "DU/2004/880"⟩, ⟨100, "DU/2004/880"⟩, ⟨101, "DU/1997/724"⟩, ⟨118, "DU/2004/880"⟩, ⟨136, "DU/2004/880"⟩, ⟨141, "DU/2004/880"⟩, ⟨144, "DU/1997/724"⟩, ⟨154, "DU/2002/1204"⟩, ⟨157, "DU/2004/880"⟩, ⟨159, "DU/1997/724"⟩, ⟨159, "DU/2021/1718"⟩, ⟨160, "DU/1997/553"⟩, ⟨160, "DU/1997/724"⟩, ⟨165, "DU/2004/880"⟩, ⟨166, "DU/2021/1718"⟩, ⟨173, "DU/2004/880"⟩, ⟨176, "DU/1997/724"⟩, ⟨179, "DU/2004/880"⟩, ⟨187, "DU/1991/27"⟩, ⟨188, "DU/1997/724"⟩, ⟨205, "DU/2005/114"⟩, ⟨206, "DU/2004/880"⟩, ⟨207, "DU/1974/141"⟩, ⟨213, "DU/1997/724"⟩, ⟨235, "DU/1997/724"⟩, ⟨261, "DU/2011/1092"⟩, ⟨269, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2375
