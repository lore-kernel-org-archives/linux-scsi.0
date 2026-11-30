Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072417;
	b=B1uIbbEePDGHu2PIagDOwnv3oUoeEdTyoeC+MeIbOpvBVAO8D8Z//OxPjvluzYzJSm56
	 7UN/+qM084HQ9SXyK+9gpS1rZf+YiQ/SZz7kRbO8QHvs5CndhT5k+9QxJmtJye4ey3pvG
	 /WpLtpBuWozZbBJF4T3jG52l0SZEy/xd9PJZ/rRlhrcp3zFMAtmCEehd9IpVYI1s7F13d
	 AIVh5ScxkvHMpR5nNlrsE+NcAaNosagedDUeyGtYFG4C+/VL20bG3oqBwDdcoMK7NhM0k
	 AM3YNgpwxxhO9u7kAc8d/+YLnryEmJ6vDcHDUAxcF+W9TuysLDFLVsX4RFX1kDNONyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	b=JXQlR6c4RVdHGELNIoWUWPPYM57as6wMT/M6p2z4s+Csf9Vh6cToJqTSk16gQ3nmABte
	 ibyqpOkW5VMFgDOtdwXB0LVH2hd+IChyMCrF7JSnx0pYzKpGp3rXiH3wtutnXbLZjhcyr
	 V6jPPkXVUkFVrYA7RlqWt8su1qVGaTaZLVk1YkzMBbFcDk2M4m0X2xAKTgesX/WcZP0M0
	 rDCaTbis5Esau6mSQKogtMTL1DkICSS0Ui9uJoNzRv018XbE+7kuwzrvMCoup47b1of92
	 lWVmfn94NXZulqpXdIRGaeM8cOVZPOYJypAd1lmTEnDvcc1zrT4HJhh7l8sVg4okfrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g26jKR8c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90820606A32C;
	Mon, 30 Nov 2026 21:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g26jKR8c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072417;
	b=SS/+tCvBPsnGBcAQBthXEgEjkdtHI5xRmZBxZjaQ6t7VX7fbYnpYWE2Y5yxZj2TSGiuh
	 dcX19/cLlVpcB3kC2REAISx0xjQgaf9EF8mrOTZ0dF3+m1Rf8sB4qfarPQAA0GVIkny8w
	 fbd7ASiWEB+0eHE9ZWTo2jmwZ8no+1hhjsAuCXq+IVONX/nLFSvkmvrbQ1t6mlYfRMtu0
	 /DfbuThXS8/zLFjTlr8/6p5Lj3tS04hvmhJzFXV2Ma1QXJpBM2lDhko79CL9+mpqsKXSm
	 iTmWefTEIzlt2afPJdRcmrHxs5fggHs9KQBbMY71OWi3Ig+kaEz+t/sAjB7K6b9f5PA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	b=CnQ0wOqOH+4YUdaVF+jjh/BwvoREYO6uyNjI7fktPodQTvm6u4/7tptS2MZVTXFU3aqT
	 BC+Wc39xNVTXD1dKacLa1Ey6NXJTHRswhutW0y2Gb1gRD+mZrUG2bX57zdXqmOX0+DBzA
	 p0gK3KSbYYzbercZ7T4WcTQLQ55pZserKtbMnzsBUfyMmyCma0vlQ+WaFBxPD8bvrbY9y
	 CWHWxNe//YuuuDAMU7PgSAySnAZd0poV5PN0jvohhpz6wk1Oa0wnrLLmurNSZtcgyzPGF
	 Xh91k/P2uy9TX7gRs3IrvMzglHbYQ7CMg1+MKhW7nzegzTFyNnhB8JkTS357oRhhMYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDEAD1F00898;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072417;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g26jKR8c0YD49bWpU3UshYbRbZuojepjmNLp5QyxnvB093BYTHks5kvC7z+5udFZ5
	 zFxhVDDcC2YsBb7lu1mVUWsjcRcdi/nutkLCfbsi26vwHydOWX5KmC+MlFHoqsSKdl
	 h/OhIyEdWGPzZLISXBNgJ/YxZ1/mERrSOFeNJ8EzhTk+QaPaT2+Qgb/kknHHaolSyc
	 lFRAmwFEmUQX9J6zWeVLvoNcjXWD3YWKkSE1nUaswGjpMGn2TMwT5PyTZoeswRc84K
	 Ntx5mKMtf3Z6nBn+HFuTZY29ppN9OKYATiGSvbvOaWt398Lbj1JH15Lb0qMFImKBdV
	 YdE8WQEslAhrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6830A4E9F6;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:03 -0600
Subject: [PATCH v20 02/13] scsi: ibmvfc: fix potential clobbering of rc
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
Message-Id: <20261130-ibmvfc-fpin-support-v20-2-50beb6e4b62a@linux.ibm.com>
References: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
In-Reply-To: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=1441;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=Z6uTUVF99114KIaBIL+OEPQ5ARZyj3zkeJEc6NfZxW4=;
 b=yGBXOmpcxuwF6bKaYjyTUTkLg9SmvVpqoC1vIKylgrP+DFRN9zssTsLG8vLMdC1C3LY4fgmvz
 Nlc9UdVregqCvU83fZT6tn9ilhZD5NZxM+GGC7DJp0xAKZW7ZTn15bz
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


