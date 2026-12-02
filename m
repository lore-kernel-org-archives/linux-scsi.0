Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210450;
	b=ynCFoW1UwDlQVEW+znMDHdjoaR09IuF4uLUPKW0HqfUSPoTvbQwvvWRXOXQRvdLg20lw
	 zFQSBaawYAaFgv58RaZtp7coeZ4sNl7oCaEhCs4DTvh6jUuDEv8CkRSSqPpsv1riyDPgd
	 lYzFRPjirbPTYLjyK5byiVJleSfqJ2Vs6XPGd/UAQaRg++HvCsvURaq1ZSmRSUfJnuKEB
	 EYf0ss0KUpuxARL2N0zk7Z08oBI9RfuQMlCmQSBN5WbEagwVmQOf2ue1rTWyGms9mQF9Q
	 39NtUTdHZgtMEdt0XkcnVFhoZJEljxaUfPGgsoVMMsZmu+35HItohM0CkZuJLs0NOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
	b=ejgIQYZUuXDQxkQEiegRH/Q3kJBJilNz0Sndt3FtbA8U+kY4+ABwML2/xxG2/sGmjQBm
	 Dc2JOntvhNVeDQ6SqNwXmgWEh/n4YmlHGp8dQIy8MfAbYd4hDhpNbZdgEP8t2U/vm+rRy
	 KyxZpEYDFdJjApP4mw0229Kv4SxZRHZyL8lGKRlP6HG7Ez0v/5V4+wNe8e75mBb9sMd0s
	 FZ6k5iHsTNPEuaZS3aAhmNMmcVXJV6VQPtIfKM86/ma7865ZoUcQt79IrIsKVGN/ohFUC
	 qgofVlBJ+yIu0tTFyQK0ALXmW6UW3Pc+3dkjAQrqwLImop7/i2TxempkZY1NDfGmj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0865F606A332
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 11:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0865F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5PQ2201520
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 11:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=; b=NWs5mKmgH6xlgZCt
	XJ6LWF57kEgl5E/cQXW8d0yPwm1XQ6I8MCOUtiyw1RjbblWVwSmbFmuE3nTIvQKK
	+wW+H0vfzYZRrVu9dMJXnKPS3pWwzj6RwFc7C3Un82yIvzFOiXRnCslp2jx83mgu
	M1cXFabrUYxRe0APNKfEoP8INbzrBH61r7MByqL+y0ZKqsEF3sLnu6fSpSYXQfZ0
	Vhrj/IY2xKhbPv+cz6fa8X2Z1Fba1CzQMH/WY84P5CBlo9hlr5yKxj1UrcDqg3cR
	7aY9K3YQjfwgTgni3D/rFLw0J9+XZa9qiyc7TD+cxkrhToOJA0LzlFbChXlSZ/Tu
	J+yGrA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jj8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 11:20:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94965dfec53so128323685a.1
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 03:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210447; x=1796815247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=NSfD2CHOKV5xJo7t99Pkjzk2z71G6Ns9AhQhZ/IBWx5y1dSym4VZ0kBHpm1hLqUtyY
         YDBIrv3xJVW9458TpnoTocP8SKzUAd+6RLfuNQsaGv5dsJcRrkElUX+YWL0dF6Rvd1Ih
         5JoqR8WMw+gHtKrS+k21b3zY442QlocU2hfrvL/GW995IFE1M+4Gvg8RcnwR5tz1PqnU
         qem0Vsv/3n6UqwU5t50lGj2OHjw1pU0mhKeA6N0ygFsJVw1ZOlGavh6DtaHEQlxYLFVh
         7IJUggsfeo6sniMslGf69Tuyo+AvYtreTAUzqgyn8pJBj/Fa6DgwbyXSd5ExSFbWxDvu
         rC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210447; x=1796815247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=O6ZMnpY5lk7QxkpzWQERq+R3CsgH7gSnTevymMjnL7ckTB1Pw98ubc30yqef2ucEUk
         3Bkc9RlxOzoUhSL/PvKsH9BoUR5L0qP67JjtZ7A2Ft4i4kUuntMakwNyGTEdD+l0QKHJ
         YFmOikQbTkChU6HHcyKVmHw5jl9ge7En9qRiD89cGe8VWEYVynIJe3WHxsa6ft+LoDwQ
         /TOCl3zCH1O8n4ib53Ge99ThEH145KHoVMfB3B7gLY7Ihuv1/eqt2P9366vbcRmzy41a
         tNAzTPI0MZ0kjU9xAyq/m6IhNGTg9Yy0+pb3zOG5OIBEDofraqn7qt1RcViknJM7QEjo
         vszA==
X-Forwarded-Encrypted: i=1; AL+hErH6522ZAyMbZha6gZlV4QOtGtvk+89apDNzaQ3laKJyWdtXHa5NkdmzzK5kylfuH8wJSfAHSSkPKarF@vger.kernel.org
X-Gm-Message-State: APuU4Z9JNar+AEHgEn+xYK85fsdCoB/svA9w5n32kkqC9vDSWNyz0I+5
	EQ6mxgBIWxU6FH8ffwi6EaGo5ePy+krfyJi9pbrOJfrGAZE20BWlpe4Y6eVcFG8EhWrkm6Aa2jp
	2pn9L2A11c6RsyTsyL0WyvYUeZ2F9QFOlWFwf5egeTTOXTHW72UqI94Jwb7+lDvDx
X-Gm-Gg: AZFdTZe/ealfqilcMhTZaVe04tFPkNfYWmj+an0cN8ymBAxEJxM3PvUvZ+q+zhpkcmx
	q5HzvblrXWSth1prsmGISuko34Co/uVQ/ged/5uLINbYPTYLYBAohsAt77Bm1dX/7dph3NScoT1
	IHntPczS9rB1GNeThBPTcrF4ZYNt1EisyS5NedQwl7r+OJDLBICNzTeu8mBPCDaom+iRK5Kc2Uo
	NpKOIXoPVlclYWvGbItcVP8zKDff+smgjw8FCYvPKF8QrDCJc2gtgHmZLCRipMNIkWBBonU1H3S
	Ht04hcMByAXWKDIEStxmrkOS9siTODUQSK28YYlGT+II1EQpZAuYhOSo5qqR8fv+tokiVxEaF39
	3WFj74EQ4BmlMul9kuA5Kv1GzvHO57xrsLx2W8z0EcYKLcJBUUUEgxYP+KU2m6dCUEMyl9g==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297701385a.4.1796210446926;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297694785a.4.1796210446279;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm16270024a12.1.2026.12.02.03.20.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:20:45 -0800 (PST)
Message-ID: <ace21a2a-df5a-4158-b962-9f39fab8aa4f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:20:41 +0100
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support
 for multi gear scaling
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Ziqi Chen <ziqi.chen@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
 <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fff10 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XYNQBLmXZCThkMBn6D8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: z-2cpC_a08Be9LKyz15VRduEyW2xhf2T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXwU4njjW4UUC7
 6zKTrhylvEzjbm7CKTr6td8WMcbsU2AHKqmUGONUmMrNF2fEvat8Xjc1l79plcsJ6FveWhFyaNB
 lWPaHGTi7Z2e2M/iMW3NWhEe+TmrsYk=
X-Proofpoint-ORIG-GUID: z-2cpC_a08Be9LKyz15VRduEyW2xhf2T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX+2mc/Y26lA4r
 O4/J723rBYS5AscKIj152msONlq+39TKOxF7QFAj4Uh02D3mcqDYF7JwcdL7qsKGL2SXTysA2pw
 N9/wnKM1Grm3p3Q5QVExUzhHiQMi6LRqGAH4mR0SQQW6GsRWaBs9opTeMgvJehY6CmeVkCeUsJ+
 RO1uLlsNnCYDFu/fNNOO5oA8bSs5KU+G6BDf0Wjwwf8wlxocye1QEjGZJDsClUk854G7ZClGJA2
 eJRP7+jOrBbR5xFlbCr/y1LjoVr7K98VOBEi65vSrpekMYGJor05+RcXNW+368RuM+NENEWipUp
 wFH52u6isrhPBf0xTB+dyNAhOU7Kl6uHBkg/Zt8CzoiKy31lhlw0a9cT/N2v90tRiISCyN4ofC1
 vYyNu9cjOkN39P3HSzlgIKTwCexwC7KG5AAWfJaOzd5vAES5nWJtKYjDslJkxGyJXkwys+2D0Dr
 nCNsoj91aT708zaQeLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

On 12/2/26 9:14 AM, Giri Prasad Goriparthi wrote:
> The UFS clock frequency and gear speed do not necessarily have a strict
> one-to-one correspondence on all platforms. Introduce a device tree
> based configuration interface that allows specifying the HS gear
> speed for each supported operating frequency via the "opp-level"
> property in the OPP table. When this property is not configured, the
> driver falls back to the default frequency-to-gear mapping table.
> 
> Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
> Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---
>  drivers/ufs/host/ufs-qcom.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..cc6380ebb145 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  	bool found = false;
>  
>  	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> -	if (IS_ERR(opp)) {
> +	if (IS_ERR_OR_NULL(opp)) {
>  		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
>  		return 0;
>  	}
> @@ -2535,12 +2535,32 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  
>  static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
>  {
> -	u32 gear = UFS_HS_DONT_CHANGE;
>  	unsigned long unipro_freq;
> +	struct dev_pm_opp *opp;
> +	u32 gear = UFS_HS_DONT_CHANGE;

nite: spurious reshuffling

Konrad
