Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232541;
	b=FzN8keUNdiyDpGCWaRjiYecTz880ijFu2fwgGojtI3wyofeZGhVwsetcI15BOpZa8JnT
	 D9S52qXEFnRncXfqw8wQNZWKWDArhPD4o6RmUd8AVhU3SEzwdfIGTCFZSL1c1e/2RR2gz
	 tW/HkxAv5PLpjYsyFxlp/Z1tc2dSWGfnzJ/hCpEeEy8JwhGN7rgf1618BJZHAQLkRz2Ag
	 yVCoqiD7JoguO4tpcc706KRYF4ZwglTIusKReRScbhNWk0ZXhJHna13FfZ045Br/7dRrP
	 OM81Usvel+fBBWsdCYaY5RR++kTrIPDEs2xpgmndbn50MHlAyEd/6GgFfvf2S92wf6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232541;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	b=uTJLtg+IHCOXcJlg511NZcrvTKUUQodSFG4je0S9rYC6LKz0c4z+YvZ3WM447JFaDyxp
	 daqwjfsaPe9UFgIqWEz/qY7Waejy+KE3lci1EM5ilB8lPHPSknQ9gOlZos8cAMWwwYb/7
	 mMdVhSGHEmpYsiv3JBQ1AZNw+QiRec4Xgs0EtgqqfWBFy9XpCtS0AQfvBLt9XKM8Z498H
	 sggoWInNwN5kv5snOHdv0yXfEurnXQA3Cf07/qkw8ro+6cHLkikCdPKbVuWMI+thUQAaf
	 8nnvpVDCNXDxiVElTUph0sLjHNwARWjy+qBbie3i0iDRfPNGkADb4RrWZcK9dwsnOhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdLl5HTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AD8606A69D;
	Wed,  2 Dec 2026 17:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdLl5HTA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232541;
	b=HP/3GXKFCQkR/jqRmapQLwL5kK1H5uYjSqTGiklcQqVjSui7k7gAJPJVoK9C8KggnN3Z
	 83W0lYM49GQl9j6MPkH3nFP0tkP3bkgKBohSnjkICsNaagc3cVNmQSfLxw0ehSdogSmaA
	 NHO7pV1fTeuV4CUKrfvS1yBU7P+Vop0OiZInBJIx3G+aVb4wutDfxpX+f78zeXE31fmy+
	 vMZUzj/gowmnKzpZewE85iNYCwnVRe9Uvum2pfVK2agxui6fq7jmQ7xTbOqLi8Z+Pzal3
	 ju2tLZ6Wzo85BXVETS7fUYqm1cmymm0NVF+hfD4Gmisy7a/aZlDVgoSaZ7AvjDVaucw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232541;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	b=wL7AATtqNCTucjZyfijGNeOS6ivsZtGgyM3ok0/AGpWB6eq5VXKNJvR44KS78+k8Ul8H
	 EwnC/U25Ava1DDYoNnW4L1C5wyPtHIyBYHIjAT0lzp/HbNhUDY+BVJc14ML2AnKKpGvJ2
	 aREsVbE6fKQQOImo03TafgGlzS5cOcmTYzEsExKAjvZbrGyP2y3SbxVGqyfu+b2E0H+Jl
	 YSvD89iO27UfEsxHryq02jms2yYxq93DSzPGvs+aaJqV6qwCxPNIB+XjEKqph2D7KQJKp
	 rLkVICUvfmsCuT/5kYMGDNuqBwNxoIzalpbFHCgXJlNEaZXtKus+L4uJx3mK8PkIkpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AF0C1F00897;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232541;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FdLl5HTA1DbdYJc5rvY01OzCTbT0nueShdy3wd6OsSDa9FSbeMHmXwij69sL/6VVG
	 7kJtnQwfDkyWb9wlXYWLLD2Dl9GnQ0zMTIUM6Uq03XiMDrjbTNItIkefEU4qJ0iaOj
	 jN7Nz/qRRu9XTtfksMhQWmBMmpywwihuiCwwP2VvAFBDfaL142VazWO2oZMIB2Tlpl
	 H8tW7ZSHy8e5cBN4Y+u6pix/J+mDhiJ1x5IagwnMrY6KEz6YT5Yfp2tpbK2RRgf1u1
	 mNDMg9lmAZnHGIZt/vDFN9ft3nS3Ce6lvswLVkerP23NuIKB21iiLZUBFWTgrhcp5K
	 3HJXO0xBt8o6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD2924F557;
	Wed,  2 Dec 2026 17:28:58 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:28:56 -0600
Subject: [PATCH v21 02/13] scsi: ibmvfc: fix potential clobbering of rc
 after failed irq setup
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ibmvfc-fpin-support-v21-2-f678de2c7bb4@linux.ibm.com>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Tyrel Datwyler <tyreld@linux.ibm.com>, 
 Brian King <brking@linux.vnet.ibm.com>, Brian King <brking@linux.ibm.com>
Cc: linux-scsi@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Dave Marquardt <davemarq@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=1441;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=Z6uTUVF99114KIaBIL+OEPQ5ARZyj3zkeJEc6NfZxW4=;
 b=f9QdK05azTUTrBVm8l/oMW8yEZGPP85qU5ZFl5FtOD+6/G4cxEMiJd6G9R+oicW3lPXII0FNH
 eBdNy3zqL7wBDSVjGuqSRKtvN2jx1rlJOGYXMfuYn15x5NZKEVo0J2T
X-Developer-Key: i=davemarq@linux.ibm.com; a=ed25519;
 pk=vy0/nfobrje6EqZxuyw6a3ZstytG8WK2vf5Y3xtGrEg=
X-Endpoint-Received: by B4 Relay for davemarq@linux.ibm.com/20260216 with
 auth_id=689
X-Original-From: Dave Marquardt <davemarq@linux.ibm.com>
Reply-To: davemarq@linux.ibm.com

From: Tyrel Datwyler <tyreld@linux.ibm.com>

Fix a variable-shadowing bug in ibmvfc_register_channel() where the
irq_failed cleanup loop reused rc for the H_FREE_SUB_CRQ hcall result,
clobbering the error code returned to the caller.

Introduce hcall_rc for the cleanup loop instead.

Fixes: 0217a272fe13 ("scsi: ibmvfc: Store return code of H_FREE_SUB_CRQ during cleanup")
Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
Signed-off-by: Tyrel Datwyler <tyreld@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index 7818838669ae..145d559041f1 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -6391,6 +6391,7 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	struct vio_dev *vdev = to_vio_dev(dev);
 	struct ibmvfc_queue *scrq = &channels->scrqs[index];
 	int rc = -ENOMEM;
+	int hcall_rc;
 
 	ENTER;
 
@@ -6446,8 +6447,8 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 
 irq_failed:
 	do {
-		rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address, scrq->cookie);
-	} while (rc == H_BUSY || H_IS_LONG_BUSY(rc));
+		hcall_rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address, scrq->cookie);
+	} while (hcall_rc == H_BUSY || H_IS_LONG_BUSY(hcall_rc));
 reg_failed:
 	LEAVE;
 	return rc;

-- 
2.56.1


