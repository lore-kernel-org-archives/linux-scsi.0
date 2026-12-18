Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597644;
	b=RTTUvtZVyqKngYWzBXx5+O8wuJC8vtzVpClyjPS3zF//1TIGJSvJO8DfKJ89FFX3jeew
	 p8opI4YoW7qdFO9ru1eJZYdbLhTTN9uI4h01eLGRDBvzzBLlSrO++akIa7tk0LHYZqT14
	 IWaHNCTlpQlbBY3ppPCtyuNAOo/Q0sZd7us7zECLDEQxMiP8ocs1gZ+vgJOuYkI8vWO+l
	 fzHupY6X04qxKicc4TOBF2pOP9hp3z6RGisxxIcGz0HwH8AGECdhwQ44HkylKWtnumsAs
	 vqQzCtqNH4OOzsjnGEu6icwBLEEsIzJ/3P29Bnj8IZthqQFLRmGD+5hTci/i7tCectQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
	b=kA3vgLI7e6gQgXxt+xeTI9nUVVabHTvV2D9WiSkrYZ4AA9dMw2a44XkWkm/WkCJT5uTC
	 w+1bDXMAcm3A8taStFwIWsuUGyGVfx63OHTfNsqLSyijq7u0GmtqZ6SaKRdRw1oO4m1tP
	 bGCxBZh3xqnMjFIttFJkjcNtV/CrEwnVXXno31dcMDaeu0lF2Jo1tkRg845HX9ingp8AR
	 Gjg5+lx6lYlvONkzFKbELptjgIDD4r6I0B40B5TUW44i8YnnHD3GCVnK8TdpUF52YLYKv
	 5RttGdWXwataa396gJVwwilABK3DaC/I+R4MAhs0XPtR9egC+kPjdqCKJHaAtCLHxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo36h6+7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFF5606A6AE
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 12:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFF5606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo36h6+7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnvx3235499
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=; b=P0seG2WGcCicZHU3
	vmDly1H+f5cOPGfO2UYiRGhSiLtcTS3CqprywxBeEmhje2iuOKF/ZCbQeXbBn2nP
	bkG4oYyDu44aJJwl0mtZvflWVTU4ZUReGecY53sgPNJdJbFRJO+mjPU1Kvprqs6x
	Vc/6jg5+Lvs97+pON5Sm5rPqkB2V8TvPjDip9C/8Ek47Ih8SiwExqrHRbp04Wrko
	qqg7Mvl3aZR+noxNdSH0zI2U3KSYgj3BAaq6BwanMzde+CvbcYQKh8jUe1Aw1L7q
	ncVeMlAabsGdeko0DTnKY+z+EYfnkDJYxy0chg7X5l4btdO3+/IOJv7joC2DMheU
	EV1Qag==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygk3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso56694585a.1
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 04:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597640; x=1798202440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=jo36h6+7/KmAnCsy26Aj8whJ718osQXV2F+Tirzd1TzHYkbIkcWP6HLs9bLtFQZp6J
         /XvLMjHhuQHsAaoyzbQhmggX7NH6lnvvByizN020LQd4k87jR0RrH0BC5cTzeEZzmoQG
         TANACSV37u80NAILMINa5sHvmLH4HM6YkM4E+yFoswX+O+vefspdE9ePUzAdt/+se1nP
         10hQz3xFfbLcVwu/Ttgb8nP/G0euZEOVqG0ICtQZoDnaHjxihZJn20FPNL5X8/06yCRw
         1f2g8EOJqie+/nVbC2SAkyXL0iAW+UH2vcA0otqYh4W83FA9sj4xozorj9vMMoeS6on8
         aB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597640; x=1798202440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=tHe3GaXeGdONZ8sl1ytncCDixhUmwEOEccXPje2Fwso0+JSIQ6He+bv/U6ywp9UiOu
         XJtBKXP2M5dgqiPsQwEgAHAhC0sivOCpY18MGTYH0iGT/hYtjwmkrp8J47wjOEtKfJlr
         Tj1lv71Ce5zDTd+WWanHvHYZEHglBc6IDERLlHKqkqptdmW5pHBozB3ZZR7J6gcy9Yhm
         MfXm13TScqd+iJ//7pcD0IvNs1meTam4WBhWmyAoNOmZbcUR+Ngol9hrdMGhzhzowjzK
         8hNWCovuFDMM8aRiZFzOiseFVb6mBIXfESmeUwHDfFDr1aszG8+9ohMTd08aTj0+IGGB
         5a/A==
X-Forwarded-Encrypted: i=1; AL+hErEHNmn5IEwxDQvwrjJGI982Ij9fI6rbEZNwhVzkiolhl19hv7mxBYjw1Kf30KXjcpvUuCg+4q5HV5CW@vger.kernel.org
X-Gm-Message-State: AB4q+uEkesXkOf+5xA2fWZp4oeC7j+BFpk9C1SwaJL9bx6+NB9S3MNBe
	UjSIt91BInZC6RrV4+mHWkSnuz07D+EN0beps0TAo99AKCYssPBZN9mfF2a/rUfTPMhw2NIIiXC
	Vy9KRwmT10I/vVxuRBDb8Idbf+aSRed6luYfs9q452y/VQJS5rOTqepzK7WeqWywk
X-Gm-Gg: AZFdTZfuEU/egqQIwknd/XnJZm6U+LEGAxk08ds/nk8MlzBxC79DHU99jqgby++PMAB
	/RqVI3e3nwqOBO2ZHvB7vun82y7NrE2JJbiKZMf/Wrnie5N+CqzGCmsrKjdiJG895BW/96LIfaA
	2gebnc9EENCiERW41Rn4Rxff4Hkxe7456BRbSJg2Nog0xQ6Cy7e+qoeqLSwaKL9k95EOG9Y6pob
	azAEpPLcJq/qUR0rIYgVNtBPkbeqC7lBe/n0cL2fyqobO8iwGeA8qzfYiZqqoFMKvv6Q5Ycqv+m
	5664J7rXOKZ/FjWQczGE4TnHaG8GK/agQ3CNvbbYmkeLEtxoRFLRXHjVSetwtnKIpsi/J8buFKX
	hNSQ9sgKKfXgJ7tGPCqkqYAWzJUSdFXlM6Z12oRyd24vAcERMptRsmfyQJniy8zAUoVVBF5f8q1
	Paaxce9Q==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862400285a.6.1797597640610;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862396885a.6.1797597640210;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3944740a12.34.2026.12.18.04.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:40:38 -0800 (PST)
Message-ID: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:40:36 +0100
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: UVZ-HHFYBp0J7IGhVlgZp1LnpFeifT_m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX9GVtOVOEZFys
 H4e3jQPF5lwpFzBfnY2DZjOM1HN5SOJrzRjJFw+wITm1/z/zngQO2YDEatrd9hHZ7LTf9ntsg2r
 HD4uPBjhjWMewf6cHRHga7WRLnvZwKw0yyB9jst3KKYWMOliOB0F7yYqplsxu69b1pVD5x/YT6n
 6+njw+J8VzTflDBpltWlgaU55x3u2lsdBfcaVQh2NuJcOj2bwB71DgTwF5V2l7+vbidvcrDKS+G
 kwjsSK2nIlt3QNhbLSBXDgIsOWF3Bs5c9UcK6BegNujfeI1GaW/R/W/pWvIsRbq/UiskTW/JHGu
 7rs6xNyu+Hoe0gC4RdnK4Ufjml0MbvpAg8M7PZSv9ZpG/1KvrK3jVoXQbWrkJZdw54FxQmFeVgC
 6hAifLAC86GHGbz52AJ69hiC2YbdIUD42QWHQE0Tv+Yli19YtM6biGRQwsG1onyZoAX/aTYnofI
 +hRRfKQGcs2E3Olj4Ow==
X-Proofpoint-ORIG-GUID: UVZ-HHFYBp0J7IGhVlgZp1LnpFeifT_m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX9VUTE4h4Gzt0
 O6Ebw74nKegtMZ8Cc8lLoyHhBI+ZB9HnQjc7ZWJ60M0QRPCPl53rYj6L1DKOcBkt3SejuV5MphW
 PLfdpJkh+iqdBVp4LGcNjBWzmhh0xiU=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b2529c9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1FDPRvMq4MgV5h9ZZ7oA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

On 11/12/26 2:18 PM, Kuldeep Singh wrote:
> sdhci-msm currently exposes MMC crypto profile and sets MMC_CAP2_CRYPTO
> before enabling ICE. This leaves a window where blk-crypto can issue
> keyslot programming calls before sdhci-msm has explicitly enabled ICE.
> 
> Enable ICE during the sdhci-msm crypto early init path which ensures ICE
> is ready before blk-crypto can issue key programming calls.
> 
> Remove ICE enable call from CQE path, since ICE is now enabled
> during SDHCI crypto initialization only.
> 
> Fixes: c7eed31e235c ("mmc: sdhci-msm: Switch to the new ICE API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]




>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>  {
> -	struct sdhci_host *host = mmc_priv(mmc);
> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -
>  	sdhci_cqe_enable(mmc);
> -	sdhci_msm_ice_enable(msm_host);
>  }

We can now just set .enable = sdhci_cqe_enable

Konrad
