Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646049;
	b=EWEDqqsan6fLA5GpCNWXa1WOqwkzvRjmF8/j+IGnoWVNmrrsu+la+9PcCfjoYfK7dgIp
	 1b8WpPn0yv8gAi1VSlEiHUSU7RKC8cI9jznzF8QEWIPzkdGDLK+GSoMM2LAUcPiApP2rC
	 ZV7sOoDAHHrhVXCwvH0jiMv0e9YvD8og+XleEr3hnvcKu92jsjrxomiqhVPnt3AQb0NC/
	 /TfaZhIDInAroY8GUY42dJjNcIxTfO03GHPmZd6AF1+jQhafKEl2XPzPUr5MKgI2WBoj0
	 V5VywdT8vh+wUJwa5vhpdT8VTAT9DjB/4uVcTrH48BkZWDptGfLm6m8k9NWaPG7IQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
	b=t1bI1bZZnC3mnWCtCTxXgbFCJgomXtQBP/yq4W14fxnEXgGF00rNiqgHNKTXkfT3Nq+V
	 LOYd7/MwHUeqJ2xJKFTftA3dL0VG1mt0skeR+I/S9/qKUapFD8G0zyJFn3Ix8GYzDDhCH
	 M98gd5JM8HazaSTGUsLSXxzKp39MuRyR1oshrlnBMrW1uOzbqDUPgK38p2+mAN5dSbZrK
	 4RkyXNBp9C5t223PcfNub8D+pkabSfVvSsg/51Awm33a5hVEWBQX3X/++J0sxf38xxmYT
	 vgQBxhZ4+EO2MqJRelfiBNc2alh1I13FY1sMdzUIDOB8hMxqqE18iUFG29aVAbFI0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45229606A322
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 12:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45229606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBYG2404893
	for <linux-scsi@vger.kernel.org>; Mon, 7 Dec 2026 12:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=; b=iZvLvLNqweKKGMAc
	fEsTMt+Ru8uj/3Mn3WlbApKUWpDp1wu/kjfW2HhsIS1+gH5TyI8ETCM4gn0v9zh5
	V23iwd1rP06btRv3fvGy/OW1m3Gw3zmLemjpR28DOuRLwuMEorkwzyVsd5BBNbDQ
	mlYC3AuZJx2bLVvlLvPZuJvvyJhOrY0rU+yBIsOTtRrl1/ZVNyZ4GY9pt3YSJwpp
	Ig2pLxH3cCG40b4XAJpCRIESZE4nIvtrPR+Kq9ptW8XJm15I+1zXeEMPAtkwP6eQ
	mltBpS4NReze0GJyuobBmHaAH8nUKMfrYU65lYdOHaeE0LvcGibyLZnSg5pGcGlX
	Bm9bRQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sq2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 12:20:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so5278571cf.0
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 04:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646047; x=1797250847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=Jxr1v3zzmWbTxiL2wogs16etzMw0N1Ns2vVe7z0JEMW2qxdqeSs9bApnwguF9RfD5L
         cSo9z1BwoUn8ObtuMpYS4hnOH1ccfrXhYHyn9co3gOCYmMGKyKyvvXho879QzKLLe8EY
         oGCflDS8X9TOb6pAOLG0oU6SqeHEr01gMKesxHbWjFkDiMLYDya2G2hrF29ahGAOpPR2
         Op0e6UIHEALYSYCJuLq34TFk+7nEAy5fnKIV7rrSBl3qJrlPZnZ7dOzhIg7mQTH5dXy2
         ww4ypXdrQGkq4WNwY6v3M9icGQUnCPNWQrFro5tNjj7Ny1oeHQRK+d5QLMB4JGH7bFHY
         f1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646047; x=1797250847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=2wYjRSrXKPxyJXAQ4MnRnhlJhAvzi+SEIufRrd0MaYUKvfr0O/TUZSgRwoydu8udSH
         npBsfi3maMuQudyzbypPuPFP3bYB1QhnZ+raVo/SziVh5VGEG1NH7kazMgPIrpmnbB0J
         8OQLUA+x7q/sT5QDfznloMU1J0BO5EMn2x6/PO2FjKe5e4i5kcD8lb4a/0eDwKjz0SvI
         O6CGuN/xqRzfzdYz0POeTRcLNt7GX0K/0cYTrHXeYxHMhShJWyIoNl8niwBxOcSWcO8E
         iuzZlT2HYreY09c4KDnw6+x2vioEmg8clNMgcUzSUKMdLoRa1pMyQxrOUJ4nHoH3lXtE
         i3iw==
X-Forwarded-Encrypted: i=1; AL+hErEZgC7SsRuUy20r5xgB/qiH4Yi7ZXU85mv4BXPZwV1ZdltimlHShrMa2SwWXAfPROhV4sD24bmblZ9K@vger.kernel.org
X-Gm-Message-State: APuU4Z8BlRt5QDxJB93H8X8vUWACBH9aseaYj1AD7gdzCsIY/olOyqAQ
	hJ71eMgwEB1fciQTLR0vwSkzI+k1RtCIl9Z6HlOTfmAW1WAZ16UdSmgVsdn8ZHVxt6Aj4InEF49
	P30hyElU/kvU2yYRiuZTXUXsGZIMHXCaCxR2nPHhHL5AiNuUN/5AbaSkVg76JmCEX
X-Gm-Gg: AZFdTZeLrla9WcQiqzQL8xsGw/ZP11TPEr8IoMRpAfunCZsrCvscYCD1Kyi5gJRWC5L
	rRoYVi6898Ss3R+FbqwyidrXgkJ956czOkF8xaXI5WEigl2PuL5Lfo9fFh2qIRWB3jWpvHoRli6
	Zb+RiKG+l3I/CVcHWubt1uMeyagaIpaZDukjLNk5RWkXGzvacwvpYITqiU98eHyY5idtQ8goXQ9
	tCKvZFhgtzTtacw0hr2s6rwh1ydN6RDS87UhiPEChC+9wgG+e0oalKr2KTQbSMW4lIn8H1Qrc7M
	xJ9Ck9Q8ZqyRYZHsf5G2MNubKt05csmwyQDi2P78Tw3ZVBWBjy74elbfcFwzrK/kgfGJbToXREl
	8nfHQ8hfm+U5OoYTSbgQGV3XAbVfy5LRrkNhGPogzW2CWFBAxLsOrqFVxmcxwE3bXaO31iA==
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130775441cf.5.1796646047285;
        Mon, 07 Dec 2026 04:20:47 -0800 (PST)
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130774681cf.5.1796646046416;
        Mon, 07 Dec 2026 04:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm416040566b.47.2026.12.07.04.20.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:20:45 -0800 (PST)
Message-ID: <265f0bcc-a19f-49f9-b60a-3b6f024122ae@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:20:42 +0100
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
Subject: Re: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfXx5gx+ZLdPaSD
 W+EUJlMWF7aCcha/GLjghUK0rCkhxnX9oY1PL852IvNMRSzTmY26hS85a7lLbJTwieKUGJHdCru
 i33uwEDHmZtXt+xusOcRP3RPc+1OShFT6rZLQOdm++1aFZ1VbAdD1uLlHeUpcTvrDZL04HlTMx6
 7zTZTuUEpwgat7rAEcDGvl1HvuDNBhRZL7iZtwjoiDiIvtTsH0zgXKl+ZSLYKseIUp2lJ8FOz9m
 pnuKXVtMeh7bwLBeXifptUmqx6RrjIuG2HuyiJdU3X4WfAn6y4lkq0h58RKvIKMVckn8V6sQ3DN
 HOSlsNbjTquMvBqrljNHW/l4TnBk/SPygVy/RTf1/eoqc5h8F8oWmXX7zXxQxfUacFe2+KjaxFX
 6TkYRHeaZ52ULtVCqP1VP28Y5VMRk+hahvdFWFw+o7PbaOot9x0CgAHQy0zn+HQ8lUvdh6W2qLF
 ywwEVSd902wXUhnhF+A==
X-Proofpoint-ORIG-GUID: qgITms3BZC_24jCle1g4PY8129jQY34F
X-Proofpoint-GUID: qgITms3BZC_24jCle1g4PY8129jQY34F
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a4a0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Vcw7zEPMarRU63MKoFAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX/KEMdOyR37hj
 2ZCgMz6L+j9+WPVqlRP56ShSBrZ/zt8kReaGfr45F3yLtlpcuQsVYiihl25LyiXLpEzalifJiis
 QL9iH+WK6u4CKlq5q7MdpVbMszH51Uk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070039

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
> checks the HWKM BIST status only once. The HWKM BIST may still be in
> progress at that point, causing a spurious "HWKM self-test error"
> message.
> 
> Use readl_poll_timeout() to wait for the expected HWKM completion status
> before reporting a self-test error.
> 
> Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
