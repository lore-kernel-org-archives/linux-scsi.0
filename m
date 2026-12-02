Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208409;
	b=lAYFOoSTIOnhYhe0AlQ+knfAm1Xtvzt5/SXZhJwjJHloRBTiFbkxXKg1nbLlrH12hEsf
	 1DgW+c8DXnVpke0ha3un0AOJ2iYv+PXpSb9GBl+PywcjkpUuaxYbyppIiTp9t9vvUiBZF
	 Z4AR7ze9TOiS1VuLofOW4Nvz6i/u8ClP1yCQsKm8i8P43ABzjb73SyAzZCnSie33Gkiiw
	 JNOEc0ZBxluwSEdn+YrampMbWx6PB1W3UkNhMck8mTHfmbxyrSQyleTIfryqcpJzF78+c
	 oQgCq6qzk9y64febTJW1jbmwVvi2XczZu1DWCurx0QNCgR4KTlsidcowa4gIrPMFdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LgHzPbAxhEaLa5HEDHhaVo1huPxc2HpBXj0HcVFC2z0=;
	b=BFhAl0OdqG0uQseFJGxliP0UMgn/4+JGOeTjr9wIEJr8JZh0Z1IulDxZW/RBLe0P5QjP
	 6Wi/vB/icAmKlKPnMlAcrf4ibT/oGqdQLcRfX7cDCl60LKEsjlD7h/gJtOXHyq+Y7Iv79
	 DWqJWI/2YUZ98U8IZ9DIljxN5kF/jXLgtRaITs6/TFlHZR7irZ0VMuM7DC8xTXdXPdrJS
	 /sTE43h8ZpxsLJgU/SZ+mw2w6KwbEPR6/EvbUIWhL4qMrXzoRpvZSkTxUrqRNRWo+DkOp
	 awBfn5xWIiWJ+nSVO7e8YtQic94wPcbrZbVuCtDTCiXRrGvmjF2drjRIf0wLdGXq5uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVk5Q8Uw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcUzQ7B3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD260606A33F
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 10:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD260606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVk5Q8Uw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcUzQ7B3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2av3576119
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 10:46:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=LgHzPbAxhEaLa5HEDHhaVo1huPxc2HpBXj0
	HcVFC2z0=; b=kVk5Q8UwOTvoHw5PrynsUe8UvpJgE5bfF/7lcMDrPJWW2dazo3+
	fssyn8VaCguhDXNuKgsb6IjiO2X/wehE46fJpQZtKsK2ijv2M23u0ZSj4gPYhniI
	C5Iqbs1bUupCwXzHTCLKhLcSiVJiU2Bau1eQx2ADYVnLILp9BwLgJqCs9Fvqp7z6
	2Yc/P6HGhTIb9YUyq2rclYtsYbM8HudotQt/pASrTd4Slq9Nz6yN5mjqibYsvOqz
	9CwSd8gxZPjfObZXkjaU0zSVYjT/+GIN81K72UFCVv6lL5rsVLEf1bRtBS9UJNwB
	WXDZKsFV9PNesa41q61fJxsUMFDuOVLFpeQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3hmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 10:46:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so12932467a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 02:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208405; x=1796813205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgHzPbAxhEaLa5HEDHhaVo1huPxc2HpBXj0HcVFC2z0=;
        b=fcUzQ7B3KFsQiZPJ3MZ+CG2fQ/RbzzLlL2fQMK0xHAKmiaRO7h+2/GLHXTdByD5EMP
         5mmJoUhFq8O0AVSlB0zeMdYLpIBE5URzQHjSH9Si24W3NSH+Q9FzxyHeJJwApbNPVuY+
         WhD3THyYCSXPwCtHrYTLu1ThCcqeh0nWn+JplSkvlNfxC1Y3gT3GaNVXrdRGobBp5RdP
         J18aZlbT0iUpaPqPSgtmtRv32P+CiJ5SLr3ReZxYf46PEB9h/kXclwqniqD+bVxKWsnr
         BYDEGD3SuoSjMzl0xlhtf9Wayug9V8QZHeqfkgnn7d6UTY69On6fuL7lfWR0k8rNDI0C
         QSCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208405; x=1796813205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgHzPbAxhEaLa5HEDHhaVo1huPxc2HpBXj0HcVFC2z0=;
        b=ekAIkr68LVMQJpU26ikmm/0JFSirEob/XjeTDTwuAUtOL1Vklt3QQXqm5esLGuZ4Qn
         pFr98atjwBiiaBrDgZicWJmoK2OaoHh1HIMUp8dNu2tdT6skwwBiucBso+ackQeOIpYX
         KIvkt2eIWiFQV7EQai1MSUhXEyxkaDSCSTXH812lTpy7+vpOCr03Gb/FxEW+N6QFDxdc
         m2cNEzVmfWnd7aJ2HiCCt632OPfEr+E2EvHtH1KImtvrRkadqSSQh3zfyLqsFyKsCCZW
         3oM15UQvZT2O3hoEC8kwSK3JW3yJKoeTJ1YHGsYWIareFoqr1HubrX7zfZjD7v8xbmiV
         dSWg==
X-Forwarded-Encrypted: i=1; AL+hErF9R9Rwodm479sS7VmQhUaMgG2gILLYOFEQkmd/GtHnXuYx2yAh5T/YtmgJ1tNv3Yfw7bFkyAf5GnVr@vger.kernel.org
X-Gm-Message-State: APuU4Z/a09OuhBTF4G5LxRq90fiU4CnxbxvcG8Ar8/8vQaDe61xCOkkP
	EwfmXxPSf5Ec1n2irszThJ1XlCVJxrTfUar3mMvXCUknmCi09qPcAAZBSZ5mLtd7xxizwCj6y2R
	PW+aml8CdGGqK19+KTFArmbZkPgAHNYezeqLE221oBS71ldCw8MjiQ8Q/QKIiQ38f7mqo78JND7
	E=
X-Gm-Gg: AZFdTZcCi+Z58rkAQPdqlzUKMcUa0pBXb2eNS19MwhFqR30LnTTM6Nbg/iJGQ/gEzUA
	5mz1sKPnInaDrn1dFKNYnvMr3JuLGbKelpXWWNwYHIuK8OcG3Vkv9W51Tx56htFKGBCoDi3YY5j
	GwtWDIyjG2wPSlL1ZPfFinVtfRXRfM/YSe80k129kEha2XtUSbQLMWKSXOJPnGM781wyLrqFNLX
	AWfiSl4KvNt+fACkpYARi7nHUcLSszvLmhwykrlnMRFUYKpop7W44diHdPumH4GY6lqaIs1B+sU
	gin0K+APJsunjfjPIkWTqQOLYrU1aBd4o+H/iorfpOU+g7xC1eAqJA/VIFaA+mIF4G4zHO+HxHI
	NNZ/RIZDDZ0QPWOVJfBAglNs1FoV+Xe1WRkONPraUgA/sZY9rPtoTIDJNT1dSQ5m2Gdl4b+Gn6c
	x9uw==
X-Received: by 2002:a17:90b:2cce:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b41c95e0ecmr26059298a91.33.1796208404925;
        Wed, 02 Dec 2026 02:46:44 -0800 (PST)
X-Received: by 2002:a17:90b:2cce:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b41c95e0ecmr26059276a91.33.1796208404456;
        Wed, 02 Dec 2026 02:46:44 -0800 (PST)
Received: from hu-mapa-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm65231968a91.11.2026.12.02.02.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:46:44 -0800 (PST)
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Naveen Kumar Goud Arepalli <quic_narepall@quicinc.com>,
        Bart Van Assche <bvanassche@acm.org>,
        Maramaina Naresh <quic_mnaresh@quicinc.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Nitin Rawat <quic_nitirawa@quicinc.com>,
        Peter Wang <peter.wang@mediatek.com>, linux-scsi@vger.kernel.org
Subject: [PATCH v2 0/1] scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on
Date: Wed,  2 Dec 2026 16:16:36 +0530
Message-Id: <20261202104637.1339868-1-manish.pandey@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0ff715 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pvysCUKcqPZZpWX3KSoA:9
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: wFufheD28WYotDn7kIRlhNNpugh7F6eo
X-Proofpoint-ORIG-GUID: wFufheD28WYotDn7kIRlhNNpugh7F6eo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX2JB0GUlJ2/aH
 4n/lxpQqiMGpkewFMgXxyCVuIDNexMqo2n8tqUObkqfM0f/GI27fIg6eFevdSY07YRS/sw34tjZ
 SLTXtTARUAM49XbP7R2YYL2VIAnDgSQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX7tApyiF49AfH
 4rgVVFjIwrd3J3YEaCjQ69mXX5xZ6UetlZo9RIvUtDNMhoBJQj5pCStsaoVco5glKvAC4zki6kI
 155oSzizcqG9UH+3DtW6/oPVbSrQO/jNGKpc+1zoAckyWpRGivsGMvGDumg4d4b8GzlUBFe542z
 EJlEhSMsu8t5AcD6wo5ROHISV4z1a8HpcsKsa6oIjME/C2xvgrrDGay9bKDxFnyXvVko+R5Lbet
 VhlnyzcL2lEH7FfAHhWtT4W0nMyTlSxu0Om5tpmCimDdfN/dJF4DaPu1MS1vmb0oI6By4oh/25L
 LDlxFmjIi+lmNUdezJYYMSwgal85P83ylzaYXYtezQMLGB3qHk8EHy1yTXmh1SlPicmW8YCX53K
 qfwxO9ep5YfPKhUBDcqxlfV8+e2f7rTGNEttdC7Citx7PG2zjX8R/z3zPdKwP7TQa6BjDfMTKiB
 rss1qIIbW4WbNHz943g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

ufshcd_setup_clocks() applied the PM QoS vote only when clock scaling was
not supported, relying on ufshcd_scale_clks() otherwise. Since that path
only updates the vote while scaling up or down, and devfreq scaling never
toggles the clocks, a scale-down drops the vote while the clocks stay on.
The vote is not reference counted and nothing restores it, so the CPUs can
enter deep idle while a request (e.g. a Query request) is still
outstanding, which delays the completion interrupt and can lead to command
timeouts.

This series applies the PM QoS vote whenever the clocks are on and releases
it when they are gated off, so the vote is managed solely by the clock
on/off state in ufshcd_setup_clocks().

Changes in v2:
- Also drop the ufshcd_pm_qos_update() call from ufshcd_scale_clks(). In v1
  it was left in place, which would still reset the vote to
  PM_QOS_DEFAULT_VALUE on a scale-down while the clocks remained on,
  reintroducing the same window the patch aims to close.
- Expand the commit message to describe the scale-down path and note that
  the vote is now held for the whole clocks-on window instead of being
  relaxed at lower gears.

Manish Pandey (1):
  scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on

 drivers/ufs/core/ufshcd.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

-- 
2.34.1

