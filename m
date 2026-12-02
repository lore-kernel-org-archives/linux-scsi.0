Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204817;
	b=IY2FlLrPMHAzxnalb9BWj5Bu3Cdtjw353fsfuSKA0FKR6f+6ypWtwfFDmT+xpWsUYuGt
	 iUVsKk9fAf8m684BpQFxl8hRa2Xc2n1436AnuvHIeh58gzV0Co1WJ+Pv5ZactdnNAdhgV
	 HwvC+hm6yNdjpVpb3t3h5eybX0JdbxZbZPz0xpyyr+A2iKdBdoe5DGTe7DRiS/Hkf95Ut
	 JVNvp2Z+vWSWyrYATDCg/4QpTc0doXAGyMQ0ro1IFxWn/Z4a9Z/aLeTlq8NRWXNExaCjt
	 mSAaENnktRw5ZkEyF4yZFTxTlU1S+FaFLLSKL8AubZXCzFLrwlGodZ9KvkcoJkDgxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N8Z9S+apw=;
	b=bw7erWD3uwrVwBRq3V/jlDkF5banqyXx55UEs1GPE0Y3TUHZ0fupVEtvhsnzTiSpmEkO
	 WC3SnzYa5GU5/ifC1sPpejvPVQoRz43FpHb6T21DlLUz1oRZazkJ2+PmZh0PYVBlF51zv
	 DBpi7ZsepU6WdrLhakzUd0yFbdzmDZSHF7hyYn+dFxpnvF0k3UE9iXzyZuylIqdyzpWGx
	 sOH7tI2l9svuCse4i2jO8AhsFRvzVDLOs0hixo7prU0+0w/e8eLxxWfehiw97KyQufH8M
	 WPOsGQ3YgZh92xTtmTzCIwlUoZguOk7Uc1QuZN2S9oygZKrHBzrDkQhGa3RDKfG5dZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=boR0HH0T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dxbhtohp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47003606A322
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 09:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47003606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=boR0HH0T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dxbhtohp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLZi3193174
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 09:46:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N
	8Z9S+apw=; b=boR0HH0Tf8nul4X8i8DNR1wb8vFeqkcfSzwu+1KBlAGnlwsQ1Ei
	622fkhZqNZ5g7gqvf6tH9tLYWUt6TCQlwAc44aCqrwkkmKeDV3lga6X3qvUkcPjU
	Xl6QO4dO0JZQNOju8/dgblD3WpiCFN29QWnbfpfanVm1RVXpybLcW0M03ebbVJnQ
	gAMWFe8+TMhd0E2qRsisRhFnFXZD1C28nu17ruVWy4EkLI8itcupsKEgmiZ2ShgH
	zXffElK6HczDTZp1eAYyDEgq/7cNbgnpMis+EgQUJmALi6l8UdNcONnRTFALszwE
	ACVvy8sXfy0Bay9TBf62dV4qjpS7EFoKkrQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92x8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 09:46:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf34086c8so7659493a12.3
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 01:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204815; x=1796809615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N8Z9S+apw=;
        b=Dxbhtohpi7p63RSnUh52bC9mwVrfGsGbsHOZGjvdlctVTalRDjm6NzX9cP9+F9xmsQ
         Qini/pleMOk4r7/xlqtZglpWpRALLaUpaRmbEZLrX+XX4BDkQDDOnKCz5SpM+JFsK9eI
         UBgczMH3HF+UbXKA9XCorTz04ryaDk7e80rhp1N/R0aJ+2gvEAUE1tSG+Eb8sfCnOu3N
         aRnCUXO6WXNaqi09HKjzoqAL+wWiWHel9BhQjAJFALZ6m/0LFXXwB37boA+x/c96urSF
         Di55ew0IFO/za8pTS0PY5BPQwjltVek3ZMar0MeVVlGy3tRbBbA1fXizMulorb9okqG5
         eIRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204815; x=1796809615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N8Z9S+apw=;
        b=vwWhU43cL7T+Td4nwNJHypa9kCsQbKznkPK9vVg7JNboaMlryLMWb7QwNVa7a2dvv1
         85Ia+VK5/HGFAah3Nj4beeSFgsTCAAekdyqkEoWbQt5+iPe7T81k/4tnpjnPj/NMbrTD
         byCPBlrnetoMZGFq0i27EP1COCjMRyz5IN0DMR7edHSCixTlLxU/sq5ErCIlmyeceOnF
         VID8hm6TScTpfcvU+oblPziT/rdFhMfwtM6dJQKGTwjZ/DYVG+RyarAecgRTlY1G656n
         NBAvfiXZJEipETQrtj6Jv9vFzmJvNyGfmpKblElSg0Jf3K6o8qhnpfATUSxlGLXzOelw
         h1pw==
X-Forwarded-Encrypted: i=1; AL+hErF6FoP8Pzn1R0aCF0cBzsrmlEYr1e9sdayITKMibpLJ4v7o5udw14xP61vQpF9C7Yx+TP83Um1zZRyv@vger.kernel.org
X-Gm-Message-State: APuU4Z8/W5JSqd6+Ml/aMH8dTEnqBa/G+xBUqzYvz7rLIQfhXXYhUMaH
	AA6QKJtVFWYyDLYBUM9AKeN1skzW6h6Js3+ACK8vcRnl6k1TfvjmK0bHaIKyZJwULM4iCumng4w
	iJHA252PmqOFNrW/yKN70PsJ2nnHtP9xvjXyVtqlzkYYu/SGg+sbq/lAfh8dPVmjd
X-Gm-Gg: AZFdTZdH/+Ai0uH2U1b+56mcaA0f5hUFCArgTh3d78NKS02ZEF6bj0RCzyVRQhDiH7k
	4+rwQ9ik6phKfG8aChGUwNNEqhskk3qYFMZCJ+4IFE9WjgaDf+XVCARr3x6DDt31HFbVOKx+GJt
	NRzTnpgCRo2TDrKnIYEALGI/0b4pYr/FbvLRFzJiW/L43IthlMLZPoYUm/oQkgIz9Sq+rQogMyr
	aWO15fej9yxTTxbxbL0VZBuFXs1/TCJyWd7T0BNJ3FzmqRdidcPAQpZoHplGyxk3BMJmuCmLqhU
	8jsd7ZV7FnPwLBcG0+hRWfcKlEW5RcQnv6+8LXg/kUk4N0MT8NMax65rW5LnuDYk/+pSTeFOmMU
	DjnqlXBu4PKxxIy5IfriMJWiUDpIVw5vIXNP8XfE636/2UvAe7K0reDfVi3rTZEuSfqvcnfQ+K1
	8b/A==
X-Received: by 2002:a05:6a21:695:b0:3eb:a638:7c6e with SMTP id adf61e73a8af0-4014d860256mr39512274637.60.1796204814766;
        Wed, 02 Dec 2026 01:46:54 -0800 (PST)
X-Received: by 2002:a05:6a21:695:b0:3eb:a638:7c6e with SMTP id adf61e73a8af0-4014d860256mr39512245637.60.1796204814318;
        Wed, 02 Dec 2026 01:46:54 -0800 (PST)
Received: from hu-mapa-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm21602052b3a.8.2026.12.02.01.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:46:54 -0800 (PST)
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org,
        quic_nitirawa@quicinc.com
Subject: [PATCH 0/1] scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on
Date: Wed,  2 Dec 2026 15:16:48 +0530
Message-Id: <20261202094649.1287449-1-manish.pandey@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXzj3fFN+b2xbz
 Mj/AHiPqoGit76Kk4/S9fC1pxtVR5fFXuKOvGDuo66PrjTZzGuymWMiqmnPLePKlfuFG/PD7DiU
 G3eqr3nwwPVN0hgoI6b1KayzawFG9KXIEDQ31eatJXaKryDuIP0NpWKzhvBG92fo3d6BV1YQ2eZ
 4aIQkS28094r8zQadE1tTcYKfFMiqhLTBlSOXDJHOiMDoeRViUVyd9+I99Rh95v8/Z4UMOt+KFJ
 2mG4BAudiKbj3nyaJsjgG3em5OHU9JP7Jsqe4tHleZy4IDgQN3lPQja6WGKkg0pLtAkOvwrugJN
 DUTCqkhyfLqPZLmIBJF8Qs/M3+SXztrZS+KsMuTZG6JZOj9Wt13t5RFe2ljWCEjPnrYNDiQwbS6
 I9xD3DRo7FrfevJI8q5xfG7M7ZRCtpO1+y/JVbtyL40vlWo1tGYV+9741lDBJ0jtTc3knLZ39/m
 j77m4Qb7J12/WPYPDbA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fe910 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bJBzmEEQuQiaTAaCKQUA:9
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX/k2MNKWAn6eU
 a8plct3i5rCcd8fQoJzcbURI9CiSZCkoHzri1j/gmyNqst4Vgd42C7UHI7G912VbKMV6Qq/jg7p
 /i5XYXokvzoqRoNmw8o6dRnasxxPao8=
X-Proofpoint-ORIG-GUID: bs_BPPPH0ZeR2mRuogmvNa78Obs6B10z
X-Proofpoint-GUID: bs_BPPPH0ZeR2mRuogmvNa78Obs6B10z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020038

ufshcd_setup_clocks() applied the PM QoS vote only when clock scaling was
not supported, relying on ufshcd_scale_clks() otherwise. Since that path
only updates the vote while scaling up or down, on clock-scaling capable
controllers the vote is not held for the whole time the controller is
active. The CPUs can then enter deep idle while a request is still
outstanding, which delays the completion interrupt and can lead to command
timeouts.

This patch applies the PM QoS vote whenever the clocks are on and releases
it when they are gated off, regardless of clock scaling support.

Manish Pandey (1):
  scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on

 drivers/ufs/core/ufshcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.34.1

