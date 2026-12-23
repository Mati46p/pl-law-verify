import PlLaw.Ext

/-! DU/2010/675: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_675
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2024/1221"⟩, ⟨13, "DU/2016/1920"⟩, ⟨13, "DU/2009/100"⟩, ⟨16, "DU/1997/348"⟩, ⟨20, "DU/2007/590"⟩, ⟨24, "DU/1985/60"⟩, ⟨29, "DU/1994/414"⟩, ⟨42, "DU/2024/1221"⟩, ⟨48, "DU/2009/1240"⟩, ⟨62, "DU/2009/1240"⟩, ⟨64, "DU/2009/1240"⟩, ⟨76, "DU/2024/1221"⟩, ⟨93, "DU/2009/1240"⟩, ⟨93, "DU/2024/1221"⟩, ⟨97, "DU/2024/1221"⟩, ⟨98, "DU/2024/1221"⟩, ⟨103, "DU/2016/1920"⟩, ⟨105, "DU/2024/1221"⟩, ⟨116, "DU/1997/348"⟩, ⟨122, "DU/2024/1221"⟩, ⟨126, "DU/2009/1240"⟩, ⟨128, "DU/2020/568"⟩, ⟨136, "DU/2017/2184"⟩, ⟨137, "DU/2021/2333"⟩, ⟨138, "DU/2024/1221"⟩, ⟨140, "DU/2021/2333"⟩, ⟨151, "DU/2009/1240"⟩, ⟨176, "DU/2024/1221"⟩, ⟨180, "DU/1964/296"⟩, ⟨194, "DU/2024/1221"⟩, ⟨206, "DU/2024/1221"⟩, ⟨210, "DU/2024/1221"⟩, ⟨222, "DU/2005/565"⟩, ⟨227, "DU/2005/565"⟩, ⟨232, "DU/2005/565"⟩, ⟨253, "DU/2009/1240"⟩, ⟨259, "DU/2024/1221"⟩, ⟨283, "DU/2024/1221"⟩, ⟨287, "DU/2024/1221"⟩, ⟨315, "DU/1991/444"⟩, ⟨316, "DU/1985/60"⟩, ⟨323, "DU/2024/1221"⟩, ⟨330, "DU/1989/163"⟩, ⟨336, "DU/1985/60"⟩, ⟨339, "DU/1985/60"⟩, ⟨341, "DU/1985/60"⟩, ⟨342, "DU/2007/590"⟩, ⟨364, "DU/2001/627"⟩, ⟨365, "DU/2001/627"⟩, ⟨366, "DU/1991/335"⟩, ⟨367, "DU/2001/627"⟩, ⟨370, "DU/2024/1221"⟩, ⟨372, "DU/2001/627"⟩, ⟨378, "DU/2001/627"⟩, ⟨381, "DU/2002/1360"⟩, ⟨383, "DU/1991/335"⟩, ⟨384, "DU/2001/627"⟩, ⟨385, "DU/1985/49"⟩, ⟨386, "DU/2001/627"⟩, ⟨386, "DU/2002/1360"⟩, ⟨388, "DU/2001/627"⟩, ⟨389, "DU/1991/335"⟩, ⟨390, "DU/2001/627"⟩, ⟨390, "DU/2002/1360"⟩, ⟨391, "DU/2001/627"⟩, ⟨430, "DU/1989/163"⟩, ⟨431, "DU/2023/1234"⟩, ⟨449, "DU/2005/565"⟩, ⟨463, "DU/2024/1221"⟩, ⟨485, "DU/1997/741"⟩, ⟨495, "DU/2024/1221"⟩, ⟨501, "DU/2024/1221"⟩, ⟨507, "DU/1960/168"⟩, ⟨518, "DU/1994/414"⟩, ⟨527, "DU/1964/93"⟩, ⟨529, "DU/2024/1221"⟩, ⟨532, "DU/2003/789"⟩, ⟨533, "DU/2024/1221"⟩, ⟨535, "DU/1985/60"⟩, ⟨538, "DU/1997/741"⟩, ⟨546, "DU/2017/1529"⟩, ⟨553, "DU/2024/1221"⟩, ⟨566, "DU/1994/414"⟩, ⟨567, "DU/1989/163"⟩, ⟨568, "DU/1985/60"⟩, ⟨569, "DU/1985/60"⟩, ⟨587, "DU/2024/1221"⟩, ⟨588, "DU/2024/1221"⟩, ⟨589, "DU/2019/2019"⟩, ⟨591, "DU/2024/1221"⟩, ⟨600, "DU/1994/414"⟩, ⟨610, "DU/2005/565"⟩, ⟨616, "DU/2005/565"⟩, ⟨621, "DU/1994/414"⟩, ⟨622, "DU/1960/168"⟩, ⟨632, "DU/1964/93"⟩, ⟨655, "DU/1964/93"⟩, ⟨662, "DU/1997/741"⟩, ⟨665, "DU/2003/717"⟩, ⟨666, "DU/2003/717"⟩, ⟨670, "DU/2003/717"⟩, ⟨671, "DU/1997/741"⟩, ⟨672, "DU/2003/717"⟩, ⟨678, "DU/1960/168"⟩, ⟨691, "DU/1997/741"⟩, ⟨693, "DU/2008/1227"⟩, ⟨705, "DU/2003/1568"⟩, ⟨706, "DU/2003/789"⟩, ⟨707, "DU/2003/717"⟩, ⟨722, "DU/1997/741"⟩, ⟨725, "DU/1997/741"⟩, ⟨744, "DU/1997/741"⟩, ⟨750, "DU/2003/717"⟩, ⟨753, "DU/2017/1566"⟩, ⟨755, "DU/2017/1566"⟩, ⟨756, "DU/1995/78"⟩, ⟨760, "DU/1997/741"⟩, ⟨765, "DU/2008/1227"⟩, ⟨769, "DU/1964/296"⟩, ⟨772, "DU/1960/168"⟩, ⟨773, "DU/1960/168"⟩, ⟨776, "DU/1994/414"⟩, ⟨781, "DU/2003/721"⟩, ⟨782, "DU/2003/789"⟩, ⟨783, "DU/2007/1219"⟩, ⟨784, "DU/2009/700"⟩, ⟨785, "DU/2009/340"⟩, ⟨786, "DU/1997/741"⟩, ⟨789, "DU/1994/414"⟩, ⟨790, "DU/1994/414"⟩, ⟨796, "DU/1997/741"⟩, ⟨799, "DU/2004/880"⟩, ⟨805, "DU/1991/444"⟩, ⟨843, "DU/2001/627"⟩, ⟨844, "DU/2008/1227"⟩, ⟨846, "DU/1994/627"⟩, ⟨850, "DU/1994/414"⟩, ⟨851, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_675
