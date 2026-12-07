Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645945;
	b=Zrf2OsTnmzqa0oKnH5lkTaWzdsXkVx/MRgv5jFM/scYubjNkXx/XTAePaQO/C8wy5zZr
	 H741e1irQBPNlH8xAQw4CXG6LeP2e62pEbCt4bYvIhpbKtTtUrjgnsDZkbHSSe8IUMT9H
	 aYFTPjD0B35F7r+N7xiwyH9fQ7SPUPMbhVC4Pt+VYcmsqLkvcusliqFyC21sH+SNpJI9/
	 1OKvxeIaiTNdHOxbeYZJJ3TzEwvljviokAZ2DJdymAjIizhBX073iBAFZsCdZnC4oxLOt
	 QFvzirSeXBwJvtfOX+Y9UTLTmiVK/yEk3reL+aVmRmvtdwjGOq7Xi2kpC+LJLe/LaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
	b=X8n4R5fCtwR2X70y3RpxY+Z3MHl5jms49+jrxV7jLdUYRSj8dXQMk4cJizpsUX0IHUY7
	 RJweP+hJyMlun2Ntr5bCN0ppsm4YfwbHk7tq6sbEpZKC6TAyeKsY8X9PAdqNFJ2NcHxRG
	 5JkQyqqTbI8LlbqUR78qY34IrmD3oe7NxoqcIQ87R4C92RhuMnp9LbHG6S9i7h2WFPOcw
	 uxEf2MWFwt8I+v8RonWeciQ5R5dIQQk+tu9RHhPxtmOEeWena/kOtKr6S2iu7UbiMnU+k
	 x/H/bBmBGgI2NqZgJaazM+6o45f8xODPXm9LHb7zVbATgSCWEoRBguP6srUPVVNNLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cjt00RGN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59069606A31D
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 12:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59069606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cjt00RGN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQS5N1409606
	for <linux-scsi@vger.kernel.org>; Mon, 7 Dec 2026 12:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=; b=laAb72v1B1xOvhpr
	MUzs5b4WVjyNaLRLWtlXNE+G2ZPFgLL8G18mijDIF0Aus4mZRdMh6OL4Uw2NAI4y
	r5qtLdwX4FOnk+eBakRNC9JgEb0yJk4sD3F6qIWzpbuKde2aqzhDDcm2UlsvUoOE
	wZubjJnlm/2A3hA5XEOZqKX9Wx4cwBM3kMKaAd/DLyyP56rxDBcDlnzFkk+wBtJl
	b/0GrpvKFAW9K/Zr+LQ45mN9K0LrBsy2hwcA8yIjwZJlgRcVpEPZ89y10Zy/KzhR
	c/Ubn/XGcFdP3f/QKrlqPT21Ndqi5seSdrqV1feHT59ACXFdffSLRmdoke5pRxnB
	GFq+IA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvye9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 12:19:04 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so7589201cf.3
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 04:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645944; x=1797250744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=Cjt00RGNqnpb1o+gv+hzy17e6jA2O8PxB70DRDWTUaRtJSUpLWqAX5yAquP8TOwNrx
         vvCvp0ZGgBGLViIwGR4Mh1HFV9tvzcjqfaK/LRcSpdWzj/60fzNTuvJmKEIiARXME3U4
         DKBvrbdMI/1hOGMfGZqjmBdQZ9QEfoacynhAceoCXzYdhfk/6hNvfnvfU5GC49K02wjG
         lhpwZnbRDmnjTsh0g/dLuTy5M0rt3nZSgaVwMt7Nu4+F2G4mQ3Sw/SZISMB1smfV2eSL
         dE0hjzYcqrY+zp7bSbMCrvFFDAQ6hRVVZy5IPHppkrH20feUfDcDoNsbsp2bhb4K36zG
         pzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645944; x=1797250744;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=sC1uJf5yvzFg/y+FGrM5Oc3PXst7/+ywdGqVLcduompJySTnKtGu8aWXzeeTTkZVrV
         tmukiLF8iGx9U+Ort8S1t8B5MGNJmTAQ3KolQdSsIJXjYjPCvK5gfsO1kUlJxSqfBOF5
         FB1baq4NKowT/1goucCmo67NcsMu4IUQsxUwKR69HrSQJZwf6aQH2bX50/JoX0wmSzZk
         2V7ce4AezrFQHH+9nXX2NohxOPWAa8gPAX/x0YSx5FaijouywVMm5Zsv4zbimIYEqqYG
         4m3kGK6U1aLYQZX81UfyK4FJApiIxMpPlb0FJeD8Ju/cdgf9yNpPu+A7mQkHtE8d1CVm
         aIjQ==
X-Forwarded-Encrypted: i=1; AL+hErFYMTGUdQwLt6QV6w8QvemTvSeDW+zejtFtP/6leWDEkiL2fATwey4fdCFXpHmPS2heC2XHAha2fdqu@vger.kernel.org
X-Gm-Message-State: APuU4Z/wdLlp5LZbKQwKRK/7YwZLiFWX1guNX5lDK6eRgHo7qwCQi+NO
	2ljeaO7ScWyKBr8K85Uvw8h+EMklMb6/mOJXSr01y40FFF5YAx++b+nMmcGM39ZLGxn6SK+sieL
	8fetRzgPU+ygvOBS8vYZedHchlIMl4KkDkv2OJKb1pdgnrIDh7+VyplhFWSMAcR8x
X-Gm-Gg: AZFdTZetiv8yOor7n6uItdjvPba3ZnPMpecfKRpPt4iV5Qb1H6p1H1L+Zd6WlDSRa+S
	vCeJYtKi5ni33wnSpoI/vZkmisCaRdf5gsaatKDNOKaee+3v2pyqBem11m8JZIbt5RaSPxU0K3x
	Y35vVsKt0nPhVoe1A6/ZDOpz4vJqNuKaWD6sdVwJ0slpCjmwu5537b8d5eeB8uYNWqBh27Zf6NL
	325xDFR5MzGsyp5Zvmq0J8Uc6e+rF3aV9KDiDfp+9XC8Ak/cWpvhShmyoaMftkMk2UWZqeapz6u
	q3YyP0X7kUbdRmRBmvHSEi81cAS3X/8lY+PoMMyYpuMXnneKWfkBOec7RKJp9h7WRB9go02vTVB
	xKi4qkHjGMrKl+yGoPMlFru9wNq0pj+JFbRuATvOMGBFnZgGyauSXukHfrvlNuxsIqyvSsQ==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122311241cf.0.1796645943577;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122310851cf.0.1796645943055;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526bdb581dsm360976466b.79.2026.12.07.04.19.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:19:02 -0800 (PST)
Message-ID: <3b87f5dd-9b43-441e-bf64-b9bbfff58810@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:59 +0100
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
Subject: Re: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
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
 <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8lanNvpoWRY9X9h48Laweq_0-GqxlrOv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX1ObfL+OgRXbE
 b2ywcmPFNkA+oWStiOV9Bb6mC22CrrJ1937wXUDKAdFio6Q06/BTvupAQ+IpWpJbSpCUalvibgH
 IYVf5JtuIw/38rKFQmPsjJr0BODr9EFfdKIOVGksL13AxlPNisZ3I/65vAqCK6fRXZOnbJjCZyU
 EaIorm2NPnHmx+sQJTsBOBJh7nqKRUA1OyRAVRKcwuoLFoq6k+vopxHYF/0Addqh900rA28jXzC
 EfE06laAZjkVUhVzd0Y1TFz/pfFgrswHo+4vmkEaKLOQiaodX3jJ5bafv8nnOgR3BPVxz4dEn6d
 igMPYarvmYEgD4Q3f14se+smiiG9mIeijXMiWaPJUMdWvfQ5IeIMeq9RdDpa4f2B+NKBgANpMYj
 sMHYUMKJe3WCqz9JkDod77yaMF3ECk60socBhhEOS3aULST4VrUFQ3tQyqdEpJT3ZqItTD9xgEJ
 MA1QK4llVkKlSrbWP3A==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16a438 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=E6zwWeCtYy7uWme69ysA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 8lanNvpoWRY9X9h48Laweq_0-GqxlrOv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX2Syh34DxootU
 TsvBT1EwDguDDrM95O9SjUsEt2GKOPGrY4r+fBpAmsEsAsaRU+BlmbtZGAxgv2zKgBK8pcouZEC
 bx3wUenQte8OEt3DgBHuDgSLO+sJUN4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> If enabling the optional "iface" clock fails after the "core" clock has
> already been enabled, the core clock is left prepared and enabled which
> is wrong.
> 
> Disable the core clock on the iface clock failure path to keep clock
> prepare/enable count in balance.
> 
> Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
