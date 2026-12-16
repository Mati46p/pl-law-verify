import PlLaw.Ext

/-! DU/2019/1728: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1728
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2009/975" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/737" => .uchylony
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2017/2132" => .uchylony
  | "DU/2018/1270" => .uchylony
  | "DU/2018/1312" => .uchylony
  | "DU/2018/1954" => .uchylony
  | "DU/2018/1986" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2019/1145" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/361" => .uchylony
  | "DU/2019/39" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/643" => .obowiazujacy
  | "DU/2019/649" => .uchylony
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/752" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2019/1495"⟩, ⟨9, "DU/1964/93"⟩, ⟨17, "DU/2019/730"⟩, ⟨17, "DU/1995/439"⟩, ⟨19, "DU/1995/439"⟩, ⟨30, "DU/2019/730"⟩, ⟨30, "DU/2019/848"⟩, ⟨30, "DU/2019/1590"⟩, ⟨30, "DU/2005/565"⟩, ⟨36, "DU/1995/439"⟩, ⟨42, "DU/1995/439"⟩, ⟨43, "DU/1995/439"⟩, ⟨59, "DU/1995/439"⟩, ⟨104, "DU/2018/2215"⟩, ⟨104, "DU/2019/53"⟩, ⟨104, "DU/2019/730"⟩, ⟨104, "DU/2019/1655"⟩, ⟨134, "DU/2018/2245"⟩, ⟨134, "DU/2002/1674"⟩, ⟨146, "DU/2018/2245"⟩, ⟨146, "DU/2019/39"⟩, ⟨146, "DU/2019/730"⟩, ⟨146, "DU/2019/752"⟩, ⟨146, "DU/2019/1622"⟩, ⟨146, "DU/1998/1118"⟩, ⟨170, "DU/2019/643"⟩, ⟨170, "DU/2019/1495"⟩, ⟨170, "DU/2019/1655"⟩, ⟨170, "DU/1993/34"⟩, ⟨328, "DU/1991/350"⟩, ⟨345, "DU/2010/1427"⟩, ⟨372, "DU/1997/602"⟩, ⟨385, "DU/2004/76"⟩, ⟨399, "DU/2015/349"⟩, ⟨407, "DU/2004/76"⟩, ⟨420, "DU/2004/76"⟩, ⟨421, "DU/1991/24"⟩, ⟨476, "DU/2004/625"⟩, ⟨492, "DU/2006/127"⟩, ⟨498, "DU/2006/127"⟩, ⟨537, "DU/1995/439"⟩, ⟨550, "DU/1989/163"⟩, ⟨551, "DU/1989/163"⟩, ⟨560, "DU/1989/163"⟩, ⟨583, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2017/2132"⟩, ⟨5, "DU/2018/1312"⟩, ⟨5, "DU/2007/921"⟩, ⟨5, "DU/2015/308"⟩, ⟨9, "DU/2019/1145"⟩, ⟨17, "DU/2019/649"⟩, ⟨30, "DU/2019/700"⟩, ⟨39, "DU/2018/1954"⟩, ⟨39, "DU/2004/1800"⟩, ⟨104, "DU/2018/1986"⟩, ⟨104, "DU/2004/177"⟩, ⟨134, "DU/2013/737"⟩, ⟨146, "DU/2018/1270"⟩, ⟨170, "DU/2019/361"⟩, ⟨414, "DU/2004/872"⟩, ⟨463, "DU/2009/975"⟩, ⟨526, "DU/2004/872"⟩, ⟨571, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1728
