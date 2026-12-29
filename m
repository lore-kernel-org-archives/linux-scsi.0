Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521425;
	b=Vby1/WzpuXuNIZjyN6hG3bgbZl2YdWaPGOEPLc3fY8aVm//v5f1JiAhxOkbwm6shXs0M
	 p3zP5ib6GvRAOteiOeas5SIveUozfwAzkYx5WXB0iRmGc+AlU6G3iLKllfB4s0/XX1WK7
	 YkL6w51XcmxIBYFQebDaQGUoNA9o39raI5IN2FNyQFs1zTxrbBz4LUPa4yjFOXl/29XTv
	 BJGb1DXPFGOZhkRN+g738HJ7hL2yC0ZUI4Q5gwqYT3UWAtV6cA8qRJRYktF/mDojYBmv5
	 kQqwkNsUroNKedYWQjE1MjC6gDCC3Mg3KJgGZfPVRIJ46fJ8zhIJ+rj/Gc6aFwvvcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521425;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZVa0UFEe4frDfCecG+IybBOCKrYwYugcptN+2NTKSg4=;
	b=KrPGJJzmHWdl/EtHCAx8WHetyRMIBzvxMQGH78DzAE0Lul9u67D0On1Iao6QECviYu5+
	 Zj1o8EN+r0VJP+zxVpspK+ZREban2ctVBati975Dq2luqAj8xfEozCoF20m7rFBMTWYlp
	 Y9eOvWr7SJOFuEkOg2qzuqUtRqEiv1cYKmuy+ZJ4PviW6A8lysPlTErtTsc1CMnskvuFF
	 DbxO/v4FavZh32r+PL07iysqGOMl5F+0yFQ6pYvWq3vW2QUahIevVv+BBqRFRZH9DBVS7
	 UJacdkP21nWSTId7IulWS54iDMJ/+/bRk6WFuqFQ4eXVs7H8DWAjFsHZuvbFyJ+mQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdL5+z2p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6B0606A31F
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdL5+z2p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902001F000D9;
	Tue, 29 Dec 2026 05:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521424;
	bh=ZVa0UFEe4frDfCecG+IybBOCKrYwYugcptN+2NTKSg4=;
	h=From:To:Subject:Date;
	b=UdL5+z2pK8J0wRmQchDnQAmIZe082D9IBFScQKEDp5AnCZAndT6Q27v/A+159O9SJ
	 t0goBd39jMn3QjmBhtKxDE9zUXjJOvjoojADCaZGzjCQDn+AQAL0nOk1gCuODyu79r
	 W5rXPMbjvbQdM8HAQ2L9mJ01nW4KmdHZyZJM9vMwHJv/evt7ifCa9Q6xkpXNT/1Y3z
	 9aQC7r1bsr0jcs3b9hvJVUjTNgpoqMa5GdJ7yIpiTxsf8j5A9VrJor0JB6nAW+9wOV
	 lmZgI+wjVNFYrB86vyjU5yeqBT7gjKJDeuNU6WLQe/ef5t84mKHjT5vsjn3jZTvcXq
	 mN+LRvr/suUKA==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 0/2] Revalidate and depop support fixes
Date: Tue, 29 Dec 2026 14:16:57 +0900
Message-ID: <20261229051702.297405-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.98.0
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

Martin,

This is v2 for the depop support fixes which addresses Sashiko comments,
as well as fixing a couple of issues found while auditing the code a
little more for introducing patch 3.

These are not really dangerous bug fixes, but rather improve the solidity
of disk revalidation against runtime user changes, hrough sysfs or
passthrough commands+rescan.

Changes from v1:
 - Added patch 1 and 2 to fix races between a scsi disk revalidation and
   sysfs changes.
 - Added patch 3 to address Sashiko comment on patch 4.

Damien Le Moal (5):
  scsi: sd: fix cache_type_store() race with sd_read_cache_type()
  scsi: sd: fix race between max_write_same_blocks_store() and
    sd_revalidate_disk()
  scsi: sd: serialize sd_revalidate_disk()
  scsi: sd_zbc: always revalidate zones if depop support changes
  scsi: sd_zbc: ignore depop feature if modify zones is not supported

 drivers/scsi/sd.c     |  21 ++++----
 drivers/scsi/sd.h     |  13 +++--
 drivers/scsi/sd_zbc.c | 115 +++++++++++++++++++++++++++++-------------
 3 files changed, 102 insertions(+), 47 deletions(-)

-- 
2.98.0

