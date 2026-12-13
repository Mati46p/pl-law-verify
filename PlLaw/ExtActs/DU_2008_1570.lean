import PlLaw.Ext

/-! DU/2008/1570: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1570
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1996/404" => .uchylony
  | "DU/1997/593" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1317" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/267" => .uchylony
  | "DU/2006/1011" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2006/1695" => .uchylony
  | "DU/2006/851" => .uchylony
  | "DU/2007/1172" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/594" => .uchylony
  | "DU/2007/818" => .obowiazujacy
  | "DU/2007/89" => .uchylony
  | "DU/2008/101" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1344" => .obowiazujacy
  | "DU/2008/1346" => .obowiazujacy
  | "DU/2008/1367" => .obowiazujacy
  | "DU/2008/1463" => .obowiazujacy
  | "DU/2008/1486" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/416" => .obowiazujacy
  | "DU/2008/848" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2008/1505"⟩, ⟨18, "DU/2001/1381"⟩, ⟨23, "DU/2002/1360"⟩, ⟨32, "DU/2008/1367"⟩, ⟨32, "DU/2008/1486"⟩, ⟨32, "DU/2008/1505"⟩, ⟨32, "DU/2004/2135"⟩, ⟨33, "DU/2004/2135"⟩, ⟨34, "DU/2004/2135"⟩, ⟨80, "DU/2006/1011"⟩, ⟨80, "DU/2008/1416"⟩, ⟨80, "DU/1997/593"⟩, ⟨185, "DU/1997/593"⟩, ⟨233, "DU/2008/1505"⟩, ⟨536, "DU/2004/2135"⟩, ⟨559, "DU/2006/1410"⟩, ⟨559, "DU/2007/590"⟩, ⟨559, "DU/2007/1172"⟩, ⟨559, "DU/2008/101"⟩, ⟨621, "DU/1981/101"⟩, ⟨631, "DU/1974/141"⟩, ⟨648, "DU/2008/1344"⟩, ⟨648, "DU/2001/1148"⟩, ⟨650, "DU/1985/49"⟩, ⟨652, "DU/2006/1011"⟩, ⟨652, "DU/2008/1416"⟩, ⟨652, "DU/1997/593"⟩, ⟨653, "DU/1999/636"⟩, ⟨654, "DU/2008/1505"⟩, ⟨654, "DU/2001/1381"⟩, ⟨656, "DU/2007/818"⟩, ⟨656, "DU/2008/416"⟩, ⟨656, "DU/2008/1367"⟩, ⟨656, "DU/2003/1176"⟩, ⟨659, "DU/2008/1367"⟩, ⟨659, "DU/2008/1486"⟩, ⟨659, "DU/2008/1505"⟩, ⟨659, "DU/2004/2135"⟩, ⟨660, "DU/2006/1225"⟩, ⟨660, "DU/2008/1346"⟩, ⟨660, "DU/2008/1463"⟩, ⟨664, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/2008/271"⟩, ⟨23, "DU/2004/2087"⟩, ⟨32, "DU/2008/1027"⟩, ⟨80, "DU/2004/1317"⟩, ⟨233, "DU/2007/594"⟩, ⟨233, "DU/1996/404"⟩, ⟨631, "DU/1998/94"⟩, ⟨648, "DU/2008/848"⟩, ⟨650, "DU/2006/851"⟩, ⟨651, "DU/2007/89"⟩, ⟨651, "DU/1991/408"⟩, ⟨652, "DU/2004/1317"⟩, ⟨653, "DU/2005/267"⟩, ⟨654, "DU/2008/271"⟩, ⟨655, "DU/2006/1694"⟩, ⟨655, "DU/2003/1175"⟩, ⟨656, "DU/2006/1695"⟩, ⟨659, "DU/2008/1027"⟩, ⟨673, "DU/2001/1384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1570
