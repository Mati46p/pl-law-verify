import PlLaw.Ext

/-! DU/2005/788: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_788
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1962/49" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/353" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2001/960" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/204" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1692" => .obowiazujacy
  | "DU/2004/1758" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1842" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/2777" => .uchylony
  | "DU/2004/2781" => .obowiazujacy
  | "DU/2004/532" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/757" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/959"⟩, ⟨0, "DU/2004/1842"⟩, ⟨0, "DU/2005/757"⟩, ⟨99, "DU/2003/1176"⟩, ⟨142, "DU/1920/178"⟩, ⟨157, "DU/1991/24"⟩, ⟨158, "DU/2004/2703"⟩, ⟨158, "DU/2004/2781"⟩, ⟨158, "DU/2005/141"⟩, ⟨158, "DU/1991/425"⟩, ⟨161, "DU/1997/152"⟩, ⟨165, "DU/2000/1118"⟩, ⟨167, "DU/2002/1270"⟩, ⟨167, "DU/2004/1692"⟩, ⟨168, "DU/2003/1268"⟩, ⟨168, "DU/2004/959"⟩, ⟨168, "DU/2004/1252"⟩, ⟨169, "DU/2003/2255"⟩, ⟨170, "DU/2004/593"⟩, ⟨170, "DU/2004/2703"⟩, ⟨170, "DU/2005/565"⟩, ⟨173, "DU/2004/2703"⟩, ⟨173, "DU/2005/565"⟩, ⟨185, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1175"⟩, ⟨142, "DU/2004/1758"⟩, ⟨145, "DU/2000/353"⟩, ⟨145, "DU/2001/475"⟩, ⟨145, "DU/2003/1175"⟩, ⟨145, "DU/1962/49"⟩, ⟨149, "DU/2001/960"⟩, ⟨149, "DU/1974/85"⟩, ⟨154, "DU/1990/385"⟩, ⟨157, "DU/1998/25"⟩, ⟨158, "DU/2004/2572"⟩, ⟨161, "DU/2002/204"⟩, ⟨162, "DU/2004/2532"⟩, ⟨162, "DU/2000/960"⟩, ⟨165, "DU/2004/532"⟩, ⟨166, "DU/2001/679"⟩, ⟨170, "DU/2004/1001"⟩, ⟨173, "DU/2004/1001"⟩, ⟨184, "DU/2004/1807"⟩, ⟨184, "DU/2004/2777"⟩, ⟨184, "DU/2005/289"⟩, ⟨198, "DU/2003/1175"⟩, ⟨201, "DU/2003/1175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_788
