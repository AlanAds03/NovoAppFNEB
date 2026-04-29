using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Enum;

namespace Restituicao.Util
{
    public static class EnumExtensions
    {
        public static string ToDescriptionString<T>(this T val)
        {
            FieldInfo? field = val.GetType().GetField(val.ToString());

            if (field == null)
            {
                return val.ToString();
            }

            DescriptionAttribute[]? attributes = (DescriptionAttribute[]?)field.GetCustomAttributes(typeof(DescriptionAttribute), false);
            if (attributes != null && attributes.Length > 0)
            {
                return attributes[0].Description;
            }

            return val.ToString();

        }
    }
}
