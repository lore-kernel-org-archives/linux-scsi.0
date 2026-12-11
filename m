Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001500;
	b=GVkcSweWVCUy4VYc21CoZltw60/hYGk37XHnE2pCeMmeBCJtD0+rct4F6cqrx19WvTKq
	 89DxouyOkDCitNXDeB4oSTwU9K6vDxhbWmxbScLpMpUb5uZIphPCYEHeeKUIZZp3HIz7E
	 1ghXpm0IEmJNeheJcXSwoatIrHXIK4yUllnGvVSpqosjGpxcDdfYjGiz3DuZQGHFKk2Ew
	 wU9z/3UVuOmzwWOpUhz3X5WUODm2Qn0nHrFPlCLFCzhxdeGCs4NFcgmWE0qPRUwrPbNaD
	 LMid7jrp3wbj8PaDTCepso4Bwi0e/GmS3u3w4/0u+0rrLEJ1q8AeIbELii0gTpx+nyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
	b=mArCHQ0wGW0ExYVOIWDn9KnG2o7mgGG1jNgy8ECDXe0YGhPDcy38lqGNqTPraOXRLyzO
	 qumfLiKauGTOHw4AJQQEMLgJhDkm86DFIfSZVegVfy3pCtK8s4tw203ZVoY8VncLdWxQQ
	 QoSAT5kt/RpDQ0icJWDV1EU3BSxob1dQkxTb1COYa77pGQHJOT73n7uULUUW3xabLNjvS
	 S27Cgc5Ku5Bip4oFvs9sPeUljN40mtaP5RsvRlB2KXvdzAKqGCAFb/V2qt4LpN7zhT612
	 1EzUYsA4mWHVl5uP4fjAtFriq6Pq9jKiildumIsWNghHfMq2jWBOVvZq63OaVxwE90A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbtJaUkA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j59leiWn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AE3606A329
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 15:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AE3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbtJaUkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j59leiWn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvF6S946276
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 15:04:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3NYuCgIfRj1
	k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=; b=EbtJaUkAcjLDiYOqMuZH36t3Xai
	aUz2aeCeCuD3Mh6imYSqga/EHLckYBXMzdYBE3lxMlfVZ930aHoZXbHueKty2hw5
	SzJ/l6LfOwAXw0eTP2PynkYOFVJmdM+1D6pK7kpQ1fd4nvb7+OsHBx96VyKsnAbq
	I2f1zwOwc9qfqQjG633o/MMdp7BTV/9+rd+3UoxnGFglFig5DvO4Gp71rj8Zau/n
	x5mUD4Agt3Ts7Rj9SnHgUSVXQCuLIZAp5h1ptIkO4/1Y4ttDxKq4kZicxhtaSQqX
	w5fd9uWmR3WaxSXW9U8hIOyi+y78fJViicxxhXeiStipwIzpull+qz9eccg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hs1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 15:04:59 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso760408b3a.1
        for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 07:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001499; x=1797606299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
        b=j59leiWnNm3YlSmnae1Rec4by5jzAolWadgGSeOPA0S8jOppQqQho1alf5kupiNls5
         tQc0Ioyc+R5M+1oH5YaUhJ6qq3vlW/7q1p+2SBG7nzPRN0MrbPWW/ghQp05760VLOHZQ
         6SBp3gHDqT2RsPkjatW47nxH2imMjeJCkYZq36Nd+MAmUWMO6c/Ede0Fj1p4uwyHN3Ow
         GS9zl+5VG7nTI2piRLegfQ7lj5/sPwSLKOu51ATVbF2pFc3+k/+Tf9+AdPXaDVx+8SYN
         +N/QlqZTFPSVySDecF/dL2eot8RPX29NxBnRktUExeNe42bqwRbOLJLdjn4yvFpH0JLO
         QNdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001499; x=1797606299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
        b=xNj4SgZVPIibi0QFZzftfRSSaUqyKAJ/eT8J5FrgZfc+HDoAHWhkCSSO+Dl5VA/28j
         qIDsIxvJtslMF4iTBsl5wvuePXtNKyIzD0ukl/eTnn5gcKepihbKOpd87lepv6aUuaz1
         NF2KP5c+8r2ovYcrtaGqrcDy1S8lL0dqEbzEd3clxNjCVUnjzAS126KWy60NzqVGpK2/
         J921DZLO42R3rMddaqBE1kD0BkeRPb0XyvH1FatOcjBIDjXAEYYCm5uzedT4woCQKsYb
         9CXujoNKEmFuD72mlyaajVhFZdAWk7ykCe7wN5d6BS90mNCSMhY8Tl2mNvzah5LGOXhZ
         nkjg==
X-Forwarded-Encrypted: i=1; AL+hErEM3DCZZbvu4Cv+ExwG99QgEeP4qfXLS0x0L9t85jHk8lx/9l+sj4Mpe2jao3VeXGJQR0hzS4hSMjup@vger.kernel.org
X-Gm-Message-State: AB4q+uH8MDtUSKqxZ/PLLdnTy9RjmvB+mHMw2rQc3nWMeezDofBp5deV
	xJnHYTlJWaTYzAWyFmlEldu/eCnw8Rf3fULFoL8cZ99ijCMMkUM+Spq63A0hnc82JTSee9e5csC
	y8VwZqZAc+E3JlUg6bZh5LD1kht7AYEFCHybom40DiAuc6vhFTL8y40MAyvBNS34c
X-Gm-Gg: AZFdTZcCrLw/3WTJztBTfOXNMgO6cC5T4vM0Xqw49kEclXSDxiCIoYKGKkjqNzMc0JM
	vZrN6knXS21wtvHMHipcFUU5A9mX35jOAsiNERLfhCzpc56OwAKfsilHLDSbzUqzQlt8VMb9zEF
	7KG9DpB9SYLtOnelhrL6JUAEn/WH3+ieneRiJO+ppjEaHT4vpHDyh7bhq2N5YtaIMoFKYR8xZef
	J2ei/6ssCeSKfz8CSzW8KzPATD9sGboITrNx6u0+3OowVotlYq0vRYVaIetgfkKY09ARnyiITdZ
	USZhPk+BKURFvmp4iPDubX7Ttdkpx4yJ5UQFyuMTW8mek5llpg7okjY3/ZFndy28xFQJqdmxazw
	yRlRMZF3Bf+EuGnDfB9NGfkKWEBCz7G3wTIf1AmIb/VADGoMPuPe+p/xHte2boE3i0aCwZFS60D
	A5gr9vKJJYBhWFr1yqSE4qwtRHAeAwCFiVoMAQ60Hh2sxtrLsswRlBP/+a
X-Received: by 2002:a05:6a00:2e1c:b0:8e2:37c3:7824 with SMTP id d2e1a72fcca58-8e7c40b8c5dmr3392195b3a.11.1797001498974;
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
X-Received: by 2002:a05:6a00:2e1c:b0:8e2:37c3:7824 with SMTP id d2e1a72fcca58-8e7c40b8c5dmr3392155b3a.11.1797001498398;
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f78748sm2018105b3a.22.2026.12.11.07.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] scsi: ufs: dt-bindings: Add compatible for Seca UFS Host Controller
Date: Fri, 11 Dec 2026 20:34:52 +0530
Message-ID: <20261211150452.1265289-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com>
References: <61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX/+G02/mo2Zk7
 91KtjptQJOW9xq8xs73sCjEOtLX7zVa30kqndrSNkWRrwRKANT9a/5IAIvj5WckJwjKN3FousRz
 qlVt9tf8B/SxRe3HKSjpVylKnemrGabjBCFyYZ6Cch8c2ihzSOBXZTNUILYyXVOW+uILCtgCve6
 MwobJKZP0e2oRxe6k3Ldw11XSlL80IjMEjmyZU4mP19gjRmCu0b1rUH3lWdBjqmkBeeJCjK5mKs
 d9ymOnzCA7xXcQGNNM0IaUBZrAIXqGxKqSj9jErSk1pp49ZOQgVjM0cgfbserKQ5V7jpK2kebDy
 4qtqWHFpKkEDRDxWF3u7MYHmYWSKpfFqgxhnZ7+F2mFdKZQd0PtXWAlOR+/4sC9QCgBd+5BB4XN
 Wv1cTvrN/9vPGkCSVWifsK+LIO5fgyMXkZH5aRGQIekvAYWc88huM8luxCkJkARM+d33vkkrdDU
 +4+reRVObYfJMJEMrKg==
X-Proofpoint-ORIG-GUID: iNTGoK2Gzkw3VnrQzxNGNEdEncKc0ASi
X-Proofpoint-GUID: iNTGoK2Gzkw3VnrQzxNGNEdEncKc0ASi
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c111b cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=66HUWrymWYHPU2aT5R0A:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX1CC5BINlVzch
 /ofz6Wz9K8E3rlL041LQkzczQsY6enLPp6TnM9nIoiYK05hYlAFCevyDyaMl5JTZc1y7y1hKHyl
 NDJ01ORXQjlmboM0gNtzKkQW9dr//aU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110059

Superseded by v4, please drop this one:
https://lore.kernel.org/r/89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com

Yadu
