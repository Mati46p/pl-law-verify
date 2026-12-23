import PlLaw.Ext

/-! DU/2019/1775: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1775
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1995/439"⟩, ⟨8, "DU/1995/439"⟩, ⟨9, "DU/1995/439"⟩, ⟨22, "DU/1995/439"⟩, ⟨25, "DU/1995/439"⟩, ⟨27, "DU/1995/439"⟩, ⟨42, "DU/2024/1221"⟩, ⟨44, "DU/2024/1221"⟩, ⟨45, "DU/2005/565"⟩, ⟨79, "DU/1995/439"⟩, ⟨152, "DU/1995/439"⟩, ⟨164, "DU/2019/1728"⟩, ⟨168, "DU/2019/1728"⟩, ⟨191, "DU/2019/2020"⟩, ⟨206, "DU/2002/1679"⟩, ⟨217, "DU/2002/1674"⟩, ⟨228, "DU/1998/1118"⟩, ⟨249, "DU/1982/214"⟩, ⟨250, "DU/2002/1679"⟩, ⟨251, "DU/2008/1505"⟩, ⟨262, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨186, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1775
