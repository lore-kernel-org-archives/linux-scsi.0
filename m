Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425911;
	b=fXpFTXo7B4AHLynG6mVuQvXwHUNx8/caZ/li0rbyfq85EA9r1l3YrXyQPtnaBTYt7GDN
	 70HzPEgr10WhUQ+8TDFCtzB2F2lrv8uWGYfqWU8Q8nuXIrs40tuWHHLm8ZrncNW+XI8yT
	 SBozHw8KSBB22FKv3DT4H/HhAuMUFujnWBPGOb4ronRUU4bxk1cRjA//ZywbHRKAXF05W
	 Red5lGyTPtGSESqDZP+khHC20LMSHX3JXpcRiof2b3+G4PV+1I96Ula5D0siDtP4Bw4sn
	 zcSMSf6cajsGz9OJKCCWmvR77/QMkNz1xIv2fNVwuErIYT1Cx+p8nJ7f00kUuA1TNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
	b=fFNhhqvy2o2VtVyLY7HHRhSIu3MtwCZde9aIzlZmf7Mej6ZVQfRNVGVvS+ELpTKa2WgC
	 RYb4HOEvYMTfTlsft31w3sPBN6HnG+0hsRdCjS4xMw+b+pkKF6IpyIidgbZ+gmcs06Lkt
	 dhR2LIulDlMoJ5LZoTnLi3nQ6ca/MIWT4X6nnwfRVzcavwo8H+Opz9jdfY61xMDA9aD/R
	 1tVk2+ULDx3tGBiD90BvuHo2MvB5w5yzpoFKDolEvCj1+/fAdiuoR+q42VQauSA5f+RG0
	 5lCeaCEy3DuJAEUmx5RJc62TMDjhHAFWyg+QCOP1kQ1aaoQPAdxVgGwx7ZVEJM9NwTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRaFyDow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rq4EfaxN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BA3606A321
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BA3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRaFyDow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rq4EfaxN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEBv3909878
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=; b=MRaFyDowH2eBIRoE
	EmlDyZAZlyPCfbHhXS39X3aSedQAlbV5UZb8has2pImBVA38RB9CeuKz27gggtAt
	JlxAYMTEAect5kf3+ZoCBE9/MSbh6L6AwhCxqcpnOnoj8GSyojKVqoeAKh9tiseR
	1DffjC5+yKRfJ3Q5m6KPPPNVw7Ooovnv7kN+UlECB+PaM1p1jQullivz6oXNU7Q+
	2uTtW473EBAiqUnmnwOvZUjBm6jwnxEYbs/VaoSQHUelG61EPzelU4WZUja4X1EY
	a+sLZMrjxEo712HFKlw6Dw1FcVLw+wdBb1gpWbW/iaDEpudarOqCz30K9gA1rz5z
	KUmhDg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2ss3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e297601aabso121145b3a.0
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 04:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425909; x=1798030709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
        b=Rq4EfaxNmTAMmx+mkBjeOe6DW6HyC1HbT/0pItfKG9v3INpyBmeCIqwJWmICouyhyf
         V+4ejxXf7PW7FR+iB/8246q0M/uL/SA73ZvlJwLUYvZXB80kp441V/IyUcpRNzuzvORt
         jU4v1h55vtuXd54aGYC1CZS5wNvS14joZ2FckCFEyF6h895c8k8PCtSoim+LskEYPV+A
         23RUCgISzRrPhve2QnB09XRAN2fqIzoIo+R56H9KFgr3N+Wfmbp/dy1MqrRImEz2DR+d
         yb6Fc4TmOiJIg5ot6vmei0Si0xlciN0y2VN61LzztCUxnUd4j40xAOa2KZBnzMeQNXM/
         RnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425909; x=1798030709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
        b=gJUNUZZIbEQYwLF+gjHrvbX+ZHE43n4Xtt4U/ZmPW25kC55pDabwU2IS0E58F0frls
         WwfyiTfX9d4Uk/ZK5Ij2VQK3/ZWTWTo78Z2xt3JgUuZbrYIYt2Sj/ivnvlSuHX2hUEL3
         Q7otpoB4bQuqP8Ne//YeDeOM/glZmncFUCubSJNdz2iVohqavMxSObMfWIiwmIXN9oRx
         zIMUytzwJGjA6BLzvwKivlxlMijmZHhKazqzSK581vEqB4JUpDgpOHxgthFHZPuhRUdF
         X7AHILJKN3OIAQdB+RNxVg8oqm278LuBF76MEZAAPYzQpchiFx0zdO4MvfFG4lX4kW4/
         zSdw==
X-Forwarded-Encrypted: i=1; AL+hErF96jZblqqAqWxTPuEsYM3mBv+kJqS5gyyr6SpgTG0AnoX9JJabjGcuwTcrXzmAaMWuwePZb6l78QXx@vger.kernel.org
X-Gm-Message-State: AB4q+uFByFWgKL2cPyEbmhXktiQ8T/OWb7jfwE55xW79NS3oU22bAcxJ
	i52FupByRJe+bpJgT5Qla+TrrG0Ininnn1iFEDnf8438/w8De41rTP4qPMaZrCQ6sMQm0IvBgzj
	GdoFYKPF88cNXmvAjfZ6zOaWdXF3dTrVjjYW8iPqpgVWVeKu0ghrUtCOGPG2LYo8P
X-Gm-Gg: AZFdTZc0OdoeWi4Tw7NGieb2H6Tev/Jw2Ef+gcLpybP+pVO87Q+xs5lHlbf8CcOkumC
	hje6Z1OAsHQYBZfZwcTLtRTDYlXYdSobo71QEqmnolhFv63Ai9faNyuLBfwBzJjwFT4/jum/kOZ
	laapA4vufUpk9lMTo7DWfT12F8dBwyMaXDQduqYpdoa6sp/oaUPwnjoLyUN9jPJaeYu0N6GGPAi
	nwj5FrVNE+rKioYCRkbpfRemJhxXr2prMF/5+TzqlebU5gofzxKeoiclP1qcLSXNebjJOHA7Lpi
	4uaO2AzmHrasNBVZgOewEBHZ7pnOy8Wu12Up38QbQgKSA/XYPnsZ7sz09ShNcqmjRvL5j1V4yFa
	0hqz5ockbGOhFjWIEVY3ntVIEog4nuK4fwTxSIHNbNc8OHr/0we6nV/PA+Ml3b+kZTLhFlZpVTK
	J3C0VzXfa1R1ZxInk0QxkTBfrdDEa3rb/HEctgoa94oVAk8zjapOUoY7qMLTCXblD+EK7P6RdpV
	ho=
X-Received: by 2002:aa7:9e9d:0:b0:8a0:646e:7e16 with SMTP id d2e1a72fcca58-8f08d2e93c3mr2507023b3a.2.1797425909471;
        Wed, 16 Dec 2026 04:58:29 -0800 (PST)
X-Received: by 2002:aa7:9e9d:0:b0:8a0:646e:7e16 with SMTP id d2e1a72fcca58-8f08d2e93c3mr2507005b3a.2.1797425909004;
        Wed, 16 Dec 2026 04:58:29 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm5170838b3a.36.2026.12.16.04.58.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:58:28 -0800 (PST)
Message-ID: <593e3c08-bfbd-44d6-9459-7f20dc1f2407@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:28:22 +0530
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
Subject: Re: [PATCH] scsi: ufs: dt-bindings: Add compatible for SA7255P UFS
 Host Controller
To: Krzysztof Kozlowski <krzk@kernel.org>,
        "Martin K . Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
 <70023091-9167-432a-930a-940d19c3c3e4@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <70023091-9167-432a-930a-940d19c3c3e4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jo5OcdrcXmzMM0l1l8TcJWe4A-pCNwOw
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228af6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ymbKR9tsC9--HFqUVoEA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: jo5OcdrcXmzMM0l1l8TcJWe4A-pCNwOw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXyg1fFqPF9/Ct
 JAQYUAhckhM6RFuXS9WpiRsxR1IQLCJ1rUYBEq+vtbW6WqgVgncTaxmVQ9rOnLuRp4K9FUcob0R
 QvPm1wv+DzoLwXNAYbO+jReUsh0WF8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX8BX9JZTow6e2
 TH4WZGfS7X4jK6atDKPlIqYvQcBJ3y6Mz0jU7ur8r3Ltt7gE5gXGIgO5ZzC8OCW9JVvCpDXkDp3
 pdvNNddLENK6s+f2FacqukjBHpfOMBRLjlR9S9nvbYgsae15FrrgN4nZhwEPA5X1wTtnQDjHOZ4
 0WCvtGoHCpR1Q4ZhciNsQ/yYnou4Binpe5nhsX9aRoOAdiORQtmneJcFUfZoOT6BilEREVqQ2Pi
 R6/vkmcgPEu7MBwZzdvn+g0tbC1zWgZDa560dN9Kim784dPumitr+65cvdTlKYhOIOOzdQ8W/ds
 kcDQpLhe/Pih05F7KJd7q8b3IS1jAnpEPxKs69VBeyG1r49lU9rUd8bg7MGbFZyvV1fILf1laOR
 KwTwv6be/rzeTlzxLZz24+VlPR0Q+dEjOXX2xc0LJGnXTh+zS/UHpb/1mGWgQaF9L/50bN3jXdN
 uOk8mQBCCNiPDUq0QQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:24 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> SA7255P is the automotive variant of the Monaco SoC. Like SA8255P, its
>> platform firmware implements an SCMI server that manages UFS resources
>> such as the PHY, clocks, regulators and resets via the SCMI power
>> protocol. As a result, the OS-visible DT only describes the controller's
>> MMIO, interrupt, IOMMU and power-domain interfaces, making SA8255P the
>> appropriate fallback compatible.
> 
> All this is fine except there is no Monaco SoC upstream. No such name
> appears in the dts and bindings, except Monaco EVK.
> 
Right, it is QCS8300 instead. In v2 the commit message will say that
SA7255P is an automotive variant of the same die as QCS8300.

Thanks,
Ninad
> 
> Best regards,
> Krzysztof

