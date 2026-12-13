import PlLaw.Ext

/-! DU/2006/1043: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1043
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/49" => .uchylony
  | "DU/1963/77" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1986/180" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/526" => .obowiazujacy
  | "DU/1992/30" => .uchylony
  | "DU/1995/120" => .uchylony
  | "DU/1997/739" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/11" => .obowiazujacy
  | "DU/2000/353" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2001/1400" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2002/1180" => .uchylony
  | "DU/2002/1823" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1688" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/1944" => .uchylony
  | "DU/2005/2257" => .obowiazujacy
  | "DU/2005/757" => .obowiazujacy
  | "DU/2005/788" => .obowiazujacy
  | "DU/2006/328" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2006/993" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1990/461"⟩, ⟨22, "DU/1960/168"⟩, ⟨25, "DU/1960/168"⟩, ⟨85, "DU/2004/2135"⟩, ⟨86, "DU/2004/2135"⟩, ⟨330, "DU/1991/526"⟩, ⟨330, "DU/2000/11"⟩, ⟨394, "DU/2001/1148"⟩, ⟨415, "DU/1990/179"⟩, ⟨416, "DU/1991/425"⟩, ⟨445, "DU/2003/1176"⟩, ⟨448, "DU/2003/1268"⟩, ⟨448, "DU/2004/959"⟩, ⟨448, "DU/2004/1252"⟩, ⟨448, "DU/2005/788"⟩, ⟨449, "DU/2004/593"⟩, ⟨487, "DU/2006/328"⟩, ⟨487, "DU/2006/708"⟩, ⟨487, "DU/2006/711"⟩, ⟨488, "DU/2005/1462"⟩, ⟨488, "DU/2005/1604"⟩, ⟨488, "DU/2005/2257"⟩, ⟨497, "DU/1992/112"⟩, ⟨503, "DU/2003/1176"⟩, ⟨507, "DU/2004/959"⟩, ⟨507, "DU/2005/757"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2005/1944"⟩, ⟨8, "DU/2003/1175"⟩, ⟨17, "DU/2004/1807"⟩, ⟨20, "DU/2003/1175"⟩, ⟨22, "DU/2000/1071"⟩, ⟨23, "DU/2002/1823"⟩, ⟨23, "DU/2004/1808"⟩, ⟨24, "DU/2001/872"⟩, ⟨24, "DU/1998/577"⟩, ⟨62, "DU/2003/1175"⟩, ⟨183, "DU/2004/1688"⟩, ⟨183, "DU/1986/180"⟩, ⟨301, "DU/1986/180"⟩, ⟨325, "DU/2001/1384"⟩, ⟨396, "DU/2000/353"⟩, ⟨396, "DU/1962/49"⟩, ⟨400, "DU/2006/993"⟩, ⟨400, "DU/1974/85"⟩, ⟨415, "DU/2002/58"⟩, ⟨416, "DU/2004/2572"⟩, ⟨417, "DU/1999/1178"⟩, ⟨418, "DU/2004/2532"⟩, ⟨418, "DU/2000/960"⟩, ⟨421, "DU/2003/1175"⟩, ⟨450, "DU/2004/1001"⟩, ⟨480, "DU/2004/1807"⟩, ⟨487, "DU/2005/1365"⟩, ⟨497, "DU/1992/30"⟩, ⟨497, "DU/1995/120"⟩, ⟨497, "DU/2001/1400"⟩, ⟨497, "DU/1963/77"⟩, ⟨497, "DU/1997/739"⟩, ⟨497, "DU/2003/1175"⟩, ⟨498, "DU/2003/1175"⟩, ⟨505, "DU/2003/1175"⟩, ⟨507, "DU/2002/1180"⟩, ⟨507, "DU/2003/1175"⟩, ⟨507, "DU/2004/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1043
