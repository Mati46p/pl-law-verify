import PlLaw.Ext

/-! DU/2016/2255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1125" => .uchylony
  | "DU/2015/1242" => .uchylony
  | "DU/2015/1807" => .uchylony
  | "DU/2015/1948" => .obowiazujacy
  | "DU/2015/2273" => .uchylony
  | "DU/2015/2278" => .obowiazujacy
  | "DU/2015/613" => .uchylony
  | "DU/2016/1047" => .uchylony
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1228" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1310" => .uchylony
  | "DU/2016/1432" => .uchylony
  | "DU/2016/1440" => .uchylony
  | "DU/2016/1578" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1829" => .uchylony
  | "DU/2016/1863" => .uchylony
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1955" => .obowiazujacy
  | "DU/2016/1961" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/1997" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2048" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2180" => .uchylony
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/290" => .uchylony
  | "DU/2016/380" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/585" => .obowiazujacy
  | "DU/2016/672" => .uchylony
  | "DU/2016/800" => .uchylony
  | "DU/2016/961" => .obowiazujacy
  | "DU/2016/963" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/585"⟩, ⟨0, "DU/2016/1579"⟩, ⟨0, "DU/1964/93"⟩, ⟨6, "DU/2016/2138"⟩, ⟨6, "DU/1974/141"⟩, ⟨20, "DU/2016/1920"⟩, ⟨20, "DU/2016/1948"⟩, ⟨20, "DU/1985/60"⟩, ⟨25, "DU/2016/1984"⟩, ⟨25, "DU/1994/163"⟩, ⟨33, "DU/2016/961"⟩, ⟨33, "DU/2016/1165"⟩, ⟨33, "DU/2016/1250"⟩, ⟨33, "DU/1994/414"⟩, ⟨111, "DU/1994/591"⟩, ⟨118, "DU/1997/740"⟩, ⟨125, "DU/1997/926"⟩, ⟨134, "DU/1998/887"⟩, ⟨137, "DU/2016/1961"⟩, ⟨137, "DU/1998/930"⟩, ⟨142, "DU/2016/1579"⟩, ⟨142, "DU/2000/1037"⟩, ⟨157, "DU/2016/1165"⟩, ⟨157, "DU/2016/1228"⟩, ⟨157, "DU/2000/1321"⟩, ⟨162, "DU/2001/627"⟩, ⟨170, "DU/2015/1442"⟩, ⟨170, "DU/2015/1948"⟩, ⟨170, "DU/2002/1673"⟩, ⟨173, "DU/2016/1948"⟩, ⟨173, "DU/2016/1997"⟩, ⟨196, "DU/2016/1948"⟩, ⟨196, "DU/2016/1955"⟩, ⟨196, "DU/2006/708"⟩, ⟨199, "DU/2015/2278"⟩, ⟨199, "DU/2016/266"⟩, ⟨199, "DU/2016/542"⟩, ⟨199, "DU/2009/1070"⟩, ⟨200, "DU/2001/627"⟩, ⟨207, "DU/2016/1948"⟩, ⟨207, "DU/2013/888"⟩, ⟨210, "DU/2016/1947"⟩, ⟨211, "DU/2016/1948"⟩, ⟨232, "DU/2016/2048"⟩, ⟨232, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/380"⟩, ⟨6, "DU/2016/1666"⟩, ⟨20, "DU/2016/1440"⟩, ⟨25, "DU/2016/800"⟩, ⟨33, "DU/2016/290"⟩, ⟨111, "DU/2016/1047"⟩, ⟨118, "DU/2016/1432"⟩, ⟨125, "DU/2015/613"⟩, ⟨134, "DU/2016/963"⟩, ⟨137, "DU/2016/2180"⟩, ⟨142, "DU/2016/1578"⟩, ⟨157, "DU/2015/1125"⟩, ⟨162, "DU/2016/672"⟩, ⟨170, "DU/2015/1242"⟩, ⟨170, "DU/2015/1807"⟩, ⟨173, "DU/2016/1829"⟩, ⟨173, "DU/2004/1807"⟩, ⟨196, "DU/2016/1310"⟩, ⟨199, "DU/2015/2273"⟩, ⟨200, "DU/2016/672"⟩, ⟨207, "DU/2016/1863"⟩, ⟨232, "DU/2016/2032"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2255
