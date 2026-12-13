import PlLaw.Ext

/-! DU/2005/757: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_757
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1180" => .uchylony
  | "DU/2002/1399" => .uchylony
  | "DU/2002/1671" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1953" => .obowiazujacy
  | "DU/2003/515" => .uchylony
  | "DU/2004/1264" => .obowiazujacy
  | "DU/2004/1808" => .uchylony
  | "DU/2004/1842" => .obowiazujacy
  | "DU/2004/1954" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/67" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2004/962" => .uchylony
  | "DU/2005/115" => .obowiazujacy
  | "DU/2005/447" => .obowiazujacy
  | "DU/2005/550" => .obowiazujacy
  | "DU/2005/65" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨84, "DU/1990/461"⟩, ⟨94, "DU/1971/114"⟩, ⟨95, "DU/1991/350"⟩, ⟨96, "DU/2004/1264"⟩, ⟨96, "DU/2004/1954"⟩, ⟨96, "DU/2005/65"⟩, ⟨96, "DU/1994/214"⟩, ⟨97, "DU/1997/553"⟩, ⟨100, "DU/1997/602"⟩, ⟨103, "DU/1997/738"⟩, ⟨104, "DU/1997/740"⟩, ⟨110, "DU/2005/115"⟩, ⟨110, "DU/2005/447"⟩, ⟨110, "DU/2005/550"⟩, ⟨111, "DU/2002/1112"⟩, ⟨119, "DU/2004/959"⟩, ⟨120, "DU/2004/959"⟩, ⟨123, "DU/2004/959"⟩, ⟨123, "DU/2004/1842"⟩, ⟨127, "DU/2003/1176"⟩, ⟨127, "DU/2004/959"⟩, ⟨127, "DU/2004/2135"⟩, ⟨130, "DU/2003/1953"⟩, ⟨130, "DU/2004/2703"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/1399"⟩, ⟨95, "DU/2000/176"⟩, ⟨96, "DU/2004/67"⟩, ⟨100, "DU/2003/515"⟩, ⟨109, "DU/2001/872"⟩, ⟨109, "DU/1998/577"⟩, ⟨110, "DU/2004/2532"⟩, ⟨110, "DU/2000/960"⟩, ⟨119, "DU/2002/1180"⟩, ⟨119, "DU/2003/1175"⟩, ⟨119, "DU/2004/1808"⟩, ⟨120, "DU/2002/1671"⟩, ⟨120, "DU/2004/962"⟩, ⟨120, "DU/2004/1808"⟩, ⟨123, "DU/2003/1175"⟩, ⟨127, "DU/2004/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_757
