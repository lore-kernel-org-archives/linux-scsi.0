Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466766;
	b=cj5fBA0Y+EtkKPuqPYkx/pb++HytPdhHTuTiMcfihHaFm0b42Mvn/rMPw6FG7Z4mK2UI
	 okWV+JNvcfQULJSjzW0GQYcXeM7tWPtfdeJ4v0msBIFgF6+bzL0Em9/dvOFEAAnCRJxOZ
	 2KK+9bVBsl8vU5ArOf4Ea3AOVQEzSxl3MkB1GAYjxgiStCt+IN1GAbzgPgB2pohhfCai8
	 dYF8LdP5bokHflb0HgqyT1XSal68HNuvzUqql+wvn77I7SViMkUx0ofgq1SzXYMvkwu8T
	 4vsH5wsimtXRe+MLI7RWJL2pGG9mxpqiEvuDPU9tOQ2w+2It3NQm7EaQTQC0edz2FWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0yVgAwTOCcYp3uRwOf/s1B1eRM2ZIGpgHD6+s2EMpI=;
	b=IjgY9gCR+gufNTUNwHRKUs3jDIOopKhULZJefW1MKEjwfm3gWrz1Sl36QmVEDCkqrELp
	 Y55dRXSJDdVlXYxP1SYHV9N0d7BcS33pa7O2sPFMpYJgccvIP88HcLe0JYLgVnPveuguF
	 QEqF3K9q+reTJCpQVumDlNNexMAFa2vwV8u7nuoPuSOAgDMI29d8tHkKQ6kixoQqQzRen
	 CcJCUYbOWbE2u9WUaQ8amvMifrZwG3BcpgCyW3gl+Ua8akdeecQ2rSmhH34TOiplgt24+
	 m3XeaWIihs4+RAzBytJGWzxD71VEUeOY+5hkwzFqdbZAx9kVeezrFZCq1gV2CSt+h6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBqgyVRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECE4606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 14:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBqgyVRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3121F000DA;
	Mon, 28 Dec 2026 14:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466765;
	bh=p0yVgAwTOCcYp3uRwOf/s1B1eRM2ZIGpgHD6+s2EMpI=;
	h=From:To:Cc:Subject:Date;
	b=RBqgyVRjCxZHBTbGCeIRwtNtbcAEcsFlWNe/HGaCY+hMJ8XDOOLZAhy20vFc5x6Li
	 0jNLW+GtQWM9rFmGYn//yePTZlx95SseXSgosvNDdOoglxlSzLZ6XRcbzNeLoszmvQ
	 1KGFB1mzAmR9knS+TRwI/lfzFi3NKVXa2JV3orFLZN53adFKT7EHBqunSjOyfrBrgg
	 +Qt0f3pnu5KNiygLOZeBlSju35JYsTvCkoDHaAnRHu17gu8cAUx/kDNQsWgQIhgujJ
	 radvW54xLRDQbmS8xhDmiYn1w6IQ72isHhGZl/pmhhPvy06x+5zmb1vSeRP7LW9N3a
	 T5P3s6OF0BdiA==
From: Sasha Levin <sashal@kernel.org>
To: James Bottomley <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Anil Gurumurthy <anil.gurumurthy@qlogic.com>,
	Sudarsana Kalluru <sudarsana.kalluru@qlogic.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: bfa: Mark driver as BROKEN
Date: Mon, 28 Dec 2026 09:06:04 -0500
Message-ID: <20261228140604.330126-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

bfad_im_queuecommand() is built with DEF_SCSI_QCMD(), so it takes
bfad_lock while holding the SCSI host_lock. bfad_iocmd_lunmask() holds
bfad_lock while bfad_reset_sdev_bflags() takes host_lock, so a LUN mask
enable or disable from the bsg vendor interface that races with I/O can
deadlock.

Fixing this means changing the locking of the I/O path, and that needs
testing on an adapter. The card was last produced in 2013 and nobody
seems to run it anymore.

Make the driver depend on BROKEN as a first step towards removing it. If
anyone still uses it, they'll notice and can speak up. If nobody does, it
can be removed in a release or two.

Found with slockdep, a static lock-order checker.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/Kconfig b/drivers/scsi/Kconfig
index ba5d85be85267..ca444a26d3b43 100644
--- a/drivers/scsi/Kconfig
+++ b/drivers/scsi/Kconfig
@@ -1524,6 +1524,7 @@ config SCSI_BFA_FC
 	tristate "Brocade BFA Fibre Channel Support"
 	depends on PCI && SCSI
 	depends on SCSI_FC_ATTRS
+	depends on BROKEN
 	help
 	  This bfa driver supports all Brocade PCIe FC/FCOE host adapters.
 
-- 
2.53.0

