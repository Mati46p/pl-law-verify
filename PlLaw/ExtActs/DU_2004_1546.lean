import PlLaw.Ext

/-! DU/2004/1546: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1546
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/245" => .uchylony
  | "DU/1996/335" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1998/25" => .uchylony
  | "DU/1998/685" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/131" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/1192" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/937" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/448" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/2016" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/919" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1514" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2004/871" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1994/591"⟩, ⟨17, "DU/1997/939"⟩, ⟨18, "DU/1997/939"⟩, ⟨19, "DU/1997/939"⟩, ⟨69, "DU/1964/93"⟩, ⟨261, "DU/1997/926"⟩, ⟨304, "DU/2000/1037"⟩, ⟨354, "DU/1997/741"⟩, ⟨493, "DU/1994/163"⟩, ⟨535, "DU/2000/1037"⟩, ⟨594, "DU/2004/871"⟩, ⟨599, "DU/1964/93"⟩, ⟨703, "DU/1997/940"⟩, ⟨828, "DU/1996/561"⟩, ⟨1056, "DU/1994/414"⟩, ⟨1409, "DU/1964/93"⟩, ⟨1536, "DU/1964/296"⟩, ⟨1840, "DU/2001/1800"⟩, ⟨1840, "DU/2002/1271"⟩, ⟨1840, "DU/2004/1291"⟩, ⟨1840, "DU/1995/59"⟩, ⟨1846, "DU/1990/179"⟩, ⟨1908, "DU/1920/178"⟩, ⟨1909, "DU/1983/207"⟩, ⟨1914, "DU/1991/24"⟩, ⟨1915, "DU/1992/86"⟩, ⟨1925, "DU/1994/591"⟩, ⟨1936, "DU/1994/627"⟩, ⟨1943, "DU/1995/654"⟩, ⟨1959, "DU/1996/703"⟩, ⟨1966, "DU/1997/934"⟩, ⟨1971, "DU/1997/939"⟩, ⟨1978, "DU/1997/926"⟩, ⟨1982, "DU/1998/887"⟩, ⟨1988, "DU/2002/1922"⟩, ⟨1992, "DU/2003/535"⟩, ⟨2026, "DU/2002/1178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2002/447"⟩, ⟨3, "DU/1997/754"⟩, ⟨4, "DU/2002/694"⟩, ⟨15, "DU/1999/1178"⟩, ⟨17, "DU/2002/665"⟩, ⟨69, "DU/2004/27"⟩, ⟨84, "DU/1993/202"⟩, ⟨354, "DU/2000/543"⟩, ⟨493, "DU/1996/335"⟩, ⟨703, "DU/2003/919"⟩, ⟨828, "DU/2002/1397"⟩, ⟨1056, "DU/2003/2016"⟩, ⟨1770, "DU/1999/1178"⟩, ⟨1840, "DU/2001/937"⟩, ⟨1846, "DU/2002/58"⟩, ⟨1908, "DU/1996/245"⟩, ⟨1909, "DU/2004/1514"⟩, ⟨1914, "DU/1998/25"⟩, ⟨1915, "DU/2000/654"⟩, ⟨1925, "DU/2002/694"⟩, ⟨1936, "DU/2001/1192"⟩, ⟨1939, "DU/2000/131"⟩, ⟨1939, "DU/1995/18"⟩, ⟨1943, "DU/2000/1070"⟩, ⟨1954, "DU/1996/2"⟩, ⟨1960, "DU/2002/447"⟩, ⟨1960, "DU/1997/754"⟩, ⟨1971, "DU/2002/665"⟩, ⟨1979, "DU/1998/685"⟩, ⟨1979, "DU/2000/550"⟩, ⟨1985, "DU/1998/1121"⟩, ⟨1988, "DU/2004/177"⟩, ⟨1989, "DU/2003/391"⟩, ⟨2026, "DU/2002/448"⟩, ⟨2026, "DU/2003/1151"⟩, ⟨2026, "DU/1997/933"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1546
