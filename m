Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816894;
	b=sAuT81Y7zjhzt4y8VnE56Ece6+XPt6oLvwJOvvbeq9TXjtyzeQzl7e559ZQ5WTCnkHya
	 ktAWniCARup5yxyhCbGXHjsvIEMtFk8q17qOREk4vPua/kz1qBSDM354dHMxpqfUqEzCu
	 O87kNAAWsKBfMl/YphN18VWPQfspZ39YRnn8M6lUoa+jfoXmubDoEnCGKiEKFCiIPmE8O
	 WrM3nggb4ybkGJucGetIoWdAvQEEhX4n38Mqulq02TB+rfHZrZBcH7ZRchhBYzPJEQ2tf
	 rU2fqBdg2Um6vPBurwLLGYev3nfv0NZyydsFHT8/HFoAi6+w75C9kwPOZoQ49UUzinA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EnMIOzKKTyFFKHn/mUHtsk3E4t2TbAZ7kjYX3D8ZvlI=;
	b=kAUy8L2XZTUdOn2rDemWQDXdbI1Jfoy/+W9SkVdqNFz0xdL3IJ2mDSBIUo/T0XGOgOKj
	 MTwVkewaU8cT6Iw4GB1+HpGegBEcg8WdpSLwkKO4keapbJD0nZcY5NTjHjqQc6XLnJowN
	 riDUGv4L8MItd6Q7nO8NNQpRarjmpn9U/IHo5d4FhNg73SH8MXXYH23pLvJD/Nx5TGCfw
	 MGqjLICZoiW54gallQRluEdY9+nWtohdOanDYuxYlHgRseM0q1ySOXUdHuSxrCF2N3zao
	 vIShJvr5b0shV/fShxCIotW4xUiMrj5y1Tlsr+mGaIVVxIxcwUBQnA3gR12RJGnnFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DKdnvMC0;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C71606A32F
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 11:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C71606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DKdnvMC0
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUFWL3502975;
	Wed, 9 Dec 2026 11:48:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=EnMIOzKKTyFFKHn/mUHtsk3E4t2TbAZ7kjYX3D8Zv
	lI=; b=DKdnvMC0qcGAdzslHHwAEMYzFdH7SEsKFvsIGXMKoZqVeYF76HJzX9ZeE
	FeT4UfBjPwGOLdkGbVLNLZNtMPygp3tW6heYGgeqUbPd/uy2vYJ+OLFmLkKa+ciO
	0UKrMkMdSjm81o3ww9dA5Tei9OXejfDp0v6Pvk+QLWXtGKk+/JGji9jDU5eDij1B
	I6Mi3KFb/C9lBs2fwD8gsHsNbm7F6AUzbbsz950lLGDuFi58nehXxeit7BTGx51Q
	zsuU0QScK/AQpWMeGGbAq2zXnMcmrwj29GfgK/j01CSqepA7+JOL5D//pkB53FlU
	b0JUAOzbo/ffT8B8nrcV36Rv1lPiQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab43e2e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 11:48:01 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYWHt1285093;
	Wed, 9 Dec 2026 11:48:00 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjms7t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 11:48:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9BlwMl26608150
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 11:47:58 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E83B5805A;
	Wed,  9 Dec 2026 11:47:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B9FA958052;
	Wed,  9 Dec 2026 11:47:51 +0000 (GMT)
Received: from li-490f1a4c-28f1-11b2-a85c-a0996190c129.ibm.com.com (unknown [9.43.94.62])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 11:47:51 +0000 (GMT)
From: Raman Singh <raman13@linux.ibm.com>
To: Tyrel Datwyler <tyreld@linux.ibm.com>,
        "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] scsi: ibmvfc: restrict trace attribute to root
Date: Wed,  9 Dec 2026 17:17:44 +0530
Message-ID: <20261209114744.281053-1-raman13@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX884jahBYiA1M
 lwvXa4l+NLPnKqGoF/hH/YxSh6dGviARUaCdpTg9chnCEAQs5puNR1/yHL3RF9q3H0/pcdjANWp
 MVBYxe1Es1QlYcfLqkfK/hyPFCbl03j7Es4YOhUsPAAVngyiYNu73AC//2/4FVNuVh8Vs2rQypX
 LYBa3og/D1mPUX10fx2SiQvjxfuTJvrkHU0TvRFy9u4Y48rAvYPpmUSCYzcPN/m2f1M8s+aWfpn
 YkoCkfPfUNNiORhOPNWstAWw8FFDezr41nw526qmZv32Ek/HfAQ1+1zMAYIAoQl8GfUUVnwewYt
 +yeVjlo0Nz7CxQFsdRK1HUADvDJhp3q9zMPPddvD7BWaSj75NIXY1xaQHHfTq3R/vlQ9lSZ5FpP
 5jPjX0vSHjYEGKEibrJCPc+MHkl69H5xI6ieyhJBqLICC5Z0S84K7VppiUDDM8NFvWs6FPvubyC
 prC2tMq0LZIumNUmceQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXwWnGK/nGLXeK
 1hR5L5Wj3z0AcF2Dk68nmFfW8DlSkIri9N891QzYwHEVmii29H/MlRrokj4fS+PmoqBJ35feUnO
 dkruoai45iE1dUqKziCLNBPnBCqNbXA=
X-Proofpoint-GUID: tb3Qzg8Ntay7drLXiqYp1Klie1UvSl2d
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b193ff1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=XEwcQkRoLYMw6VTbF48A:9
X-Proofpoint-ORIG-GUID: FlDlnFatT_qBtDZGZy_Do4eCw5tjHFVh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

The ibmvfc driver exposes its internal trace buffer through the sysfs
binary attribute /sys/class/scsi_host/host*/trace. The attribute is
created with mode S_IRUGO (0444), so any local user can read it.

Each entry in the buffer is a struct ibmvfc_trace_entry, and the first
member at offset 0 is the raw struct ibmvfc_event *evt pointer. Reading
the file therefore hands unprivileged users 64-bit kernel virtual
addresses. Disclosing these addresses weakens KASLR and makes other
kernel exploits easier.

This can be reproduced by reading the file as an unprivileged user:

  $ stat -c "%a" /sys/class/scsi_host/host*/trace
  444
  $ su -s /bin/sh nobody -c "head -c 16 /sys/class/scsi_host/host1/trace"
  <binary data containing kernel pointers>

The trace buffer is a debugging aid meant for developers and
administrators, so there is no need for unprivileged access.

Change the mode of ibmvfc_trace_attr from S_IRUGO to 0400 (S_IRUSR) so
that only root can read it. With this change the read above fails with
"Permission denied".

Tested-by: Maram Srimannarayana Murthy <msmurthy@linux.ibm.com>
Signed-off-by: Raman Singh <raman13@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index aa7ae81df41b..b840a9f2c647 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -3760,7 +3760,7 @@ static ssize_t ibmvfc_read_trace(struct file *filp, struct kobject *kobj,
 static const struct bin_attribute ibmvfc_trace_attr = {
 	.attr =	{
 		.name = "trace",
-		.mode = S_IRUGO,
+		.mode = 0400,
 	},
 	.size = 0,
 	.read = ibmvfc_read_trace,
-- 
2.56.1

