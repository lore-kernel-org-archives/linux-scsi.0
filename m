Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796045292;
	b=kYK/60B2E8ZUhKnCi6F73oOi7zduazGiL13a7QvOSIQWf6z/8jK1rdjMQ1wvIsC5tI0u
	 +EBCQ/3+T6nfVkt9IAirwmgFPCHkTmMTpjErB9k1Jet0+6QB1nLsFJikvcyMRwIERVghf
	 DllNLNe1mAN4lVnd3Q8hiyF/h5gzNeCbXuExEqxIck/Bz4pSTs2XHiR/QTgmp8FIUuZ5K
	 KYO0fUiHn8n0eKVuqg2JoO6UwXTYy9N1MfUAnmNn5EfoKP+wBciZlL98yF6eUDw4OZ6u7
	 pc8lK9pdqCOLfOsZrtVslN5Da+AD8/xoJueIu8C9F49HGc5WNPvKDPgd7BlcvHsANxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
	b=MB961wd/c1IinpVCaXfafOlkJyhdMwSMx6uN1i9PFnU2QkCiJmi2z75jtJZEw2ZoFKY+
	 RyG6FD/lJgL33tqAc4ZLD771g6BcaUsYdkUC5JKrQn1En0VCk8/EMqmGITIIKPD/RmoOB
	 B8TxUYXvZiv2/Fo2BX+M9WblgQiDvKCqGHedkWGzkawwXHvQmRK6bSbxquXz/Uk51/Dys
	 qAZ3RgBUDdwchS0lfCX4eTPSfWAgm5J0kPVet7tSnRZfMZAjSG4CZIN6Hk0Mf10c1j3Y+
	 +BKyIYjOIQUNgbJG1hMDE8q1U52gSAMVdOQCccF02qbrwVNaVa+ASdkDFjoxkSLA1Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE;
	arc=fail smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64A6606A339
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B64A6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8FM92857848
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=; b=UqaZoDwPI+NkjBGe
	GAtn7eyEdTe/T+ZO9OfwE4ZuiZq1xkWPIZh2TwVfv3ulTgHuaFbnrqKf9EJiDaCX
	fs+wU6IEtt1Un8ak1umkXSjsoz6JWS6+VjG8XIz2DYm/UcHZLcdD+s2xXmzg90l/
	eb2rwLJVzbccHUSEG6Otv49cBJHMVhkDC/rNw/WCmpEROZhzwfCE99teTOSkTuww
	kWvFpJD9nqU1Vt3x0nGoMx+cRQcvpl7T7j/MbIMyTnK7d5AbisYRgcCC77+N/sMa
	frPBuiphhgH7G/YMIjx3AgTHLx8nGo8xfYEKqoeOTwN/hqFihnsgUxH2mH9mfX9W
	9vn7RA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ryd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:28:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04e19d945so87471595ad.3
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045290; cv=none;
        d=google.com; s=arc-20260327;
        b=YCQ6QApgELguyrKH2WZk3jFUXlDufax4kF+qpAKgWIWQfHZAONpZyDtAdjPDxIZGlN
         Oy2FdHgYJ7fOICnm/ebVQhY+mtaFjOQkOkOW5PUWJb3pHpIxymjy9eLGofjQFn2bNyQj
         ttXFVSMFbuIJa5Shq3B0PMd+qTGag7S4iLJ6MFf8of6yA5dkAGGj5wOPzAc0InwIDYax
         ZtZp3G1T/qYcLQBhLIwQgPXcUzgJ7a+WnpBwVYHFsuJyQWlj6osNjBaTbwXpwppQNEVP
         VHH68/L1b5CcOdhKwadg500kV3vH4Hsko4xkZvv43W2vBDZRCdV1zPUTYFQPgZ0EbbcM
         TpGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        fh=J2vRBjspOPlke9lAaZkYnQ2atrgbj/3R1WMV1NffsbI=;
        b=iCeT6gAuwj4W31oqjSYtP83CD0NinsOcMdM9m8Ru8/4CbIqxY7wEA4aswtRuTyYdeV
         uN2eSbZNpowQlKQubTxCJA6maOiwc3pZIIqS3nTMSoKf7WhDSweWRUFH68ZQ5mRlGfOv
         AZe4PbM30FeVQRCwP7t9RqrahzfAFQD0SDdJ7msWxm9KjZ+xeAh08s9ojkigqZXZxRXf
         81aQlPKg4RF+CHCuDPlN1d4vYDoE10sZUHmehBvY0Jh2UpjWUYvjRMW03JSJWGPlm+D9
         4NP1PFYv6OhX/hDCcRSauGFTKfY7RqU08GXtP5UIwT1QhgNg2l5MuXxWealTuwRGK8a0
         fw3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045290; x=1796650090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=YVKY+WmEi0PK7dO9DhODizQup+agETCKLaxmv1BfbGqNADu1reC9nKH6jPpqSmEXZV
         /kXih27M0nG322mbnL1acPuLxKVp9E+S83Iq5/Aj/SEAAC3Y/iyeZ6b+VnTEu0s1DPL6
         IPNbMRnPphNV7W3NGGuFTuIE9MDD0hfPu3QCkdWboshjyUzy11sEkZT3MSxt/84sa3Z7
         VShwFzzIR9Vc6HI9TPqze9sr67AZaKFZEV01DFUuROdHG67Y8LB0ZNU+9btiLKN6Ln3t
         MgGEAbLhbNlpCurrg/1k7vvE989Awwe/HqXWcnD7edDeiG6+pJ1C9q6cz2RsJZUSmqed
         qFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045290; x=1796650090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=GbAQX+0NsCPw2uASLq6BMkCmTS9Hasr0z1Etl4K8WUhN+aTMD2yHlxXxqa6Qj3LzE7
         uIDRvuXQAQIGQaHwpaX2I2GNPVMy3karIkWmMdiKTZM5ZSLzzn9JUfzHXb9yXyVcrzL1
         nrgCPof5bup3RzANNtxrf3/MfmVSSBWyVB39b2EO+xdE7W3Mzvu5HnbAA2iVN6QpH57H
         XdR1LW0R+PergAZqLXcsikl3EqjvZL0f/GHCJROF6rLJKRPNObd4B9yGaqFsGuwkhgV2
         kAKOwmB60sDdkCfaCC53whHpLkrIb9SX1A/owPZ+ruaNjunvldXNPcB1ax5Z1zJrucmb
         Q2fg==
X-Forwarded-Encrypted: i=1; AL+hErH8zWu1sfk5CaLnvNaaHkT2IjYPvzHaAf3uULM+FJAnfZktebWjwnAOEmfajoLsWQtTYu5I/dDon9HX@vger.kernel.org
X-Gm-Message-State: APuU4Z8g6wHyHRbnOxbWJzp2fbh8dSjVcDUfkIA5gh5N8FzQAtddQQXs
	AeB+pVsFt7KWilChELAuEdXcfxWb3ZO45bZTK7p+zG0TyluYfD5V2DlMccgptGqmz4+Eormc4qQ
	2AD7vaG7H7GyQY8c1UnKaOMNSQjKqNbGQ5OrbHS5R/FNdJa/J4IGrLq6hH8Vg7KVEdyOGqZihhX
	usD2UU0jyIr/oY9dSqbcylvser0bHwBZyIDUrZpMc=
X-Gm-Gg: AZFdTZfUXe3ROKJRK+7v16qJVnqJJ4hTQI2KIyUIZpLl0GFbP2lc/qF9rm2XZmOeiQW
	TU7j/dppMtW+RB36HA3mIY4Hc0k9WsqG9320Y9Z6WsgOpq4G9Dyvj+bpj+j2kFiSQl4pkEwxg7f
	L/S69GdGHm2Tz6Rp+Zsy3/opYiFX0BIRqZM13327NVz1GgmQBME7WZrosK/Q==
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f03f1d85b1mr263322605ad.19.1796045289460;
        Mon, 30 Nov 2026 05:28:09 -0800 (PST)
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id
 d9443c01a7336-2f03f1d85b1mr263322305ad.19.1796045289019; Mon, 30 Nov 2026
 05:28:09 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:27:57 +0100
X-Gm-Features: Aa3M54rbjHRA3Zhv2lyZgZSAzQxWigl1IktSKQF1xsI6SrheioVnl0SoQXLCtt4
Message-ID: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 9FlN86rTEulIKSScw5ou6u0v9dPSJwNu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX/IuqXzkWFicp
 eNihwjkDcbmSjMzwQ3UGYqTOyPx0xfYAPkRa6R4E0uxCVEy1vVCR+3x3y/x/rlvl3ecWjCb2IT4
 OHgB1GQUYo3MaoTDlDogJAa6gg57CBI=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d79ea cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=gsPOF1JfWhTwtCD-0pQA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX0bOZHAhCUXP+
 6My3o52sYYGUdm/VGO/j/0O4TkTqXqadTG8dFsqRMdFV222bw3g0Y7s3+hZfdWN6orZDvuxMAlf
 jtV6ZRgxrQ3lbXDSr9GMMqBB8ZQKcZ4yMtpIk5OsOswxSa78KqpQ8njSUT3Bz+7HAvdWj5v7ps+
 2GXn2d8+Ngwd5U8edjTmVGoRVUd0FtGsycCdfFJfI2DCc313VavaBwJm2S2OgcSejkvUqVbIjtn
 z8uoWOX++oTcxZwocWUevlrCe70kNWilawqyZEZ5yN1ikmzAEp6YU68QOLq+i6DYYUVSsd5lL3d
 +mkT2ljjV24bYql5IKiffEh7Wv00CVNGo0IT1UN5WfcmrLcBKw/rvCWzJkt9x5EwSPigyg5sDUd
 hAoUFgdIXxYyWAbABzY+uFTw8SYkTKyOS5c+twZ3Q8fakZU0nn7r4B7eYrx0SMUyt23MGodxk13
 PREhWDE+PPfmCsxkwGw==
X-Proofpoint-ORIG-GUID: 9FlN86rTEulIKSScw5ou6u0v9dPSJwNu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Thu, Nov 12, 2026 at 11:39=E2=80=AFPM Abhinaba Rakshit
<abhinaba.rakshit@oss.qualcomm.com> wrote:
>
> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Eng=
ine)
> using the OPP framework. During ICE device probe, the driver now attempts=
 to
> parse an optional OPP table from the ICE-specific device tree node for
> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
> and is invoked by UFS host controller driver in response to clock scaling
> requests, ensuring coordination between ICE and host controller.

Okay, so I had a closer look at this and I think a better way forward
is to start by adding support for runtime PM for ICE. Then we can add
OPP support for ICE on top.

To implement runtime PM support for ICE, I suggest during the probe of
the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
hook up a device link from the consumer (sdhci-msm) to the supplier
(ice). In this way, there is no need for the explicit calls to
qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
will be handled through the runtime PM core.

I believe I raised a concern at v12 as well, that the $subject series
are not releasing the OPP vote for ICE beyond probing of sdhci-msm.
The OPP vote is kept forever, which I assume is not really the intent.

By adding the runtime PM support for ICE, it enables the PM domain
(genpd) to manage the save/restore of the OPP votes at runtime
suspend/resume, see genpd_drop|restore_performance_state().

>
> For MMC controllers that do not support clock scaling, the ICE clock freq=
uency
> is kept aligned with the MMC controller=E2=80=99s clock rate (TURBO) to e=
nsure
> consistent operation.
>
> Dynamic clock scaling based on OPP tables enables better power-performanc=
e
> trade-offs. By adjusting ICE clock frequencies according to workload and =
power
> constraints, the system can achieve higher throughput when needed and
> reduce power consumption during idle or low-load conditions.
>
> The OPP table remains optional, absence of the table will not cause
> probe failure. However, in the absence of an OPP table, ICE clocks will
> remain at their default rates, which may limit performance under
> high-load scenarios or prevent performance optimizations during idle peri=
ods.
>

[...]

Kind regards
Uffe
