import PlLaw.Ext

/-! DU/2002/1145: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1145
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1970/245" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/115" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/456" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1993/251" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/471" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/575" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/776" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1166" => .uchylony
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/293" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1367" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1407" => .obowiazujacy
  | "DU/2001/1408" => .uchylony
  | "DU/2001/1409" => .uchylony
  | "DU/2001/1438" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/19" => .uchylony
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | "DU/2001/471" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/329" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/820" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨59, "DU/2001/1802"⟩, ⟨60, "DU/1971/114"⟩, ⟨60, "DU/1982/125"⟩, ⟨60, "DU/1983/203"⟩, ⟨60, "DU/1985/60"⟩, ⟨60, "DU/1985/100"⟩, ⟨60, "DU/1986/193"⟩, ⟨60, "DU/1988/135"⟩, ⟨60, "DU/1989/180"⟩, ⟨60, "DU/1990/422"⟩, ⟨60, "DU/1992/101"⟩, ⟨60, "DU/1994/600"⟩, ⟨60, "DU/1995/29"⟩, ⟨60, "DU/1995/310"⟩, ⟨60, "DU/1997/349"⟩, ⟨60, "DU/1997/539"⟩, ⟨60, "DU/1997/602"⟩, ⟨60, "DU/1997/661"⟩, ⟨60, "DU/1997/724"⟩, ⟨60, "DU/1997/779"⟩, ⟨60, "DU/1997/884"⟩, ⟨60, "DU/1998/717"⟩, ⟨60, "DU/1999/931"⟩, ⟨60, "DU/2000/1228"⟩, ⟨60, "DU/2001/1149"⟩, ⟨60, "DU/2001/1371"⟩, ⟨60, "DU/2001/1438"⟩, ⟨60, "DU/2002/185"⟩, ⟨60, "DU/2002/253"⟩, ⟨61, "DU/1998/668"⟩, ⟨61, "DU/1998/756"⟩, ⟨61, "DU/1999/778"⟩, ⟨61, "DU/2000/136"⟩, ⟨61, "DU/2000/1268"⟩, ⟨61, "DU/2001/320"⟩, ⟨61, "DU/2001/1382"⟩, ⟨61, "DU/2001/1407"⟩, ⟨61, "DU/2002/329"⟩, ⟨61, "DU/2002/676"⟩, ⟨61, "DU/1985/49"⟩, ⟨62, "DU/1997/661"⟩, ⟨62, "DU/1997/770"⟩, ⟨62, "DU/2001/1194"⟩, ⟨62, "DU/2002/1112"⟩, ⟨63, "DU/1997/770"⟩, ⟨64, "DU/1997/593"⟩, ⟨64, "DU/1998/668"⟩, ⟨64, "DU/2000/948"⟩, ⟨64, "DU/2001/1194"⟩, ⟨65, "DU/2000/136"⟩, ⟨65, "DU/2000/718"⟩, ⟨65, "DU/2000/816"⟩, ⟨65, "DU/2000/1158"⟩, ⟨65, "DU/2000/1314"⟩, ⟨65, "DU/2001/18"⟩, ⟨65, "DU/2001/43"⟩, ⟨65, "DU/2001/761"⟩, ⟨65, "DU/2001/811"⟩, ⟨65, "DU/2001/1116"⟩, ⟨65, "DU/2001/1353"⟩, ⟨65, "DU/2001/1371"⟩, ⟨65, "DU/2001/1382"⟩, ⟨65, "DU/2001/1800"⟩, ⟨65, "DU/2002/253"⟩, ⟨65, "DU/2002/365"⟩, ⟨65, "DU/2002/676"⟩, ⟨65, "DU/2002/804"⟩, ⟨65, "DU/2002/1112"⟩, ⟨65, "DU/1997/943"⟩, ⟨66, "DU/2001/18"⟩, ⟨66, "DU/2001/1085"⟩, ⟨66, "DU/2001/1800"⟩, ⟨66, "DU/2002/676"⟩, ⟨67, "DU/2001/25"⟩, ⟨67, "DU/2001/1189"⟩, ⟨68, "DU/2001/44"⟩, ⟨68, "DU/2001/1802"⟩, ⟨73, "DU/2001/1085"⟩, ⟨74, "DU/2001/471"⟩, ⟨77, "DU/1971/115"⟩, ⟨77, "DU/1985/49"⟩, ⟨77, "DU/1989/192"⟩, ⟨77, "DU/1992/144"⟩, ⟨77, "DU/1997/272"⟩, ⟨77, "DU/1997/554"⟩, ⟨77, "DU/1998/668"⟩, ⟨77, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/634"⟩, ⟨0, "DU/2001/1408"⟩, ⟨59, "DU/2000/293"⟩, ⟨59, "DU/2000/991"⟩, ⟨59, "DU/2000/1191"⟩, ⟨59, "DU/2001/19"⟩, ⟨59, "DU/2001/452"⟩, ⟨60, "DU/1981/124"⟩, ⟨60, "DU/1983/35"⟩, ⟨60, "DU/1984/275"⟩, ⟨60, "DU/1988/324"⟩, ⟨60, "DU/1990/297"⟩, ⟨60, "DU/1990/504"⟩, ⟨60, "DU/1991/332"⟩, ⟨60, "DU/1991/408"⟩, ⟨60, "DU/1997/369"⟩, ⟨60, "DU/1997/677"⟩, ⟨60, "DU/1997/942"⟩, ⟨60, "DU/1999/1178"⟩, ⟨60, "DU/2000/271"⟩, ⟨60, "DU/2000/852"⟩, ⟨60, "DU/2000/855"⟩, ⟨60, "DU/2001/1081"⟩, ⟨60, "DU/2001/1409"⟩, ⟨61, "DU/1998/575"⟩, ⟨61, "DU/2001/84"⟩, ⟨61, "DU/2001/473"⟩, ⟨61, "DU/2001/634"⟩, ⟨61, "DU/2001/1367"⟩, ⟨62, "DU/1993/250"⟩, ⟨62, "DU/1994/96"⟩, ⟨62, "DU/1999/776"⟩, ⟨62, "DU/2000/489"⟩, ⟨62, "DU/2000/991"⟩, ⟨63, "DU/1993/251"⟩, ⟨63, "DU/1995/471"⟩, ⟨63, "DU/2000/489"⟩, ⟨63, "DU/2000/1166"⟩, ⟨64, "DU/2001/634"⟩, ⟨65, "DU/1999/928"⟩, ⟨65, "DU/2000/489"⟩, ⟨65, "DU/2000/550"⟩, ⟨65, "DU/2000/852"⟩, ⟨65, "DU/2001/475"⟩, ⟨65, "DU/2001/634"⟩, ⟨65, "DU/2001/954"⟩, ⟨65, "DU/2001/1207"⟩, ⟨65, "DU/2001/1229"⟩, ⟨65, "DU/2001/1441"⟩, ⟨65, "DU/2001/1450"⟩, ⟨65, "DU/2002/655"⟩, ⟨65, "DU/2002/820"⟩, ⟨73, "DU/2001/84"⟩, ⟨73, "DU/2001/1350"⟩, ⟨73, "DU/2001/1367"⟩, ⟨77, "DU/1970/245"⟩, ⟨77, "DU/1992/456"⟩, ⟨77, "DU/1997/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1145
