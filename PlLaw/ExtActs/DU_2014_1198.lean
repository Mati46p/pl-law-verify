import PlLaw.Ext

/-! DU/2014/1198: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1198
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨99, "DU/2005/565"⟩, ⟨281, "DU/1991/400"⟩, ⟨349, "DU/1982/19"⟩, ⟨350, "DU/1991/425"⟩, ⟨355, "DU/1991/425"⟩, ⟨387, "DU/1994/163"⟩, ⟨388, "DU/1997/776"⟩, ⟨416, "DU/2003/2255"⟩, ⟨418, "DU/2006/1354"⟩, ⟨419, "DU/2007/1378"⟩, ⟨421, "DU/2010/616"⟩, ⟨422, "DU/2010/617"⟩, ⟨423, "DU/2010/618"⟩, ⟨428, "DU/2010/619"⟩, ⟨435, "DU/2011/814"⟩, ⟨444, "DU/2011/887"⟩, ⟨487, "DU/1995/439"⟩, ⟨520, "DU/1974/141"⟩, ⟨540, "DU/1994/163"⟩, ⟨540, "DU/2003/2255"⟩, ⟨540, "DU/2007/1378"⟩, ⟨540, "DU/2010/617"⟩, ⟨540, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/1365"⟩, ⟨124, "DU/2003/595"⟩, ⟨346, "DU/1967/220"⟩, ⟨389, "DU/1998/685"⟩, ⟨389, "DU/2005/1365"⟩, ⟨390, "DU/2003/595"⟩, ⟨412, "DU/2003/2217"⟩, ⟨417, "DU/2004/1800"⟩, ⟨420, "DU/2010/615"⟩, ⟨420, "DU/2005/1365"⟩, ⟨422, "DU/2005/1365"⟩, ⟨540, "DU/1967/220"⟩, ⟨540, "DU/1998/685"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1198
