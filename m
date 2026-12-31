Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.81.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717346;
	b=fiU0YVOwBunUnc8aO0EHcQ/4CnKLyWiFYAbdOobLYN5ud3aD4cRPxd9flA6crPda46RY
	 xsCo+PkVlSBM152Xcf6t2wUreRw3RKLI7VQuHnfQY2ybHLh5Mh4f/4qjV+79H3UiJ8rgx
	 iq4OhkxO2ddYci9Nu69A7SGxPU6GHGHSoUF+bu+XwLF+sb4pXOLbD+Nmmq8jm4sJaSKp8
	 BgjSD49gDfIAYExPiMlYuxUQzTI0qYt8VBcaOoj6QsIzTP4oa+P6SbnKUdBFoA81RXAfW
	 7IGBgJgrSyGBMm1FpZevuqaq8V8FqNOzG/VscLdf6lxQCKwW/0cypEy4FLFPtp3YduA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717346;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=rBRqJKL/M1iXOPdcNjIyA36C98V6jMLeSuHR/kxoq/w=;
	b=yAoOAWwgk3oCtoqmjZ+Q+b2hYlNGdG9T70zugw0QfCXYz21hhta4GUmeq4kESarRnrHO
	 9TiVgB+NvvIDO8aiBFewBsACdNAFj8HzWleJBS71qnqXhnY+zbox0PhjHh5J2yfZyMWBH
	 9Fjl2fbd4r7eyX1KVZgmeM/NENYBWH7t3JKdy4nyVJVYVbUDpj+rrDNN5J1IUZSEm7S7z
	 1Aj6Y4CCB1sdj4DbKD/EXkUAkneDGJZ8EfzijraFjwUq4QyAqN3dA6akWPMnJRl55Jrgo
	 i1ZjM+AyGif5QsFr9VrO6ge278BgpJKmqAbV2JPkP8VqItTGyMv0ehUVydKKgxSV/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=lTTo8GB6;
	arc=none smtp.remote-ip=156.224.81.11
Received: from mail-m8111.xmail.ntesmail.com (mail-m8111.xmail.ntesmail.com [156.224.81.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E55606A31F;
	Thu, 31 Dec 2026 11:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=lTTo8GB6
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72df5ed17;
	Thu, 31 Dec 2026 19:42:11 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/5] scsi: leapraid: Minor fixes and cleanups
Date: Thu, 31 Dec 2026 19:42:06 +0800
Message-Id: <20261231114211.602265-1-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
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
X-HM-Tid: 0aa2cbe8583d03aekunmfec901ef188a78
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0NJVhgZGUxPTRkYQkxDS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=lTTo8GB6gn1EqLqzrI3aE5ALvyA5d506WV2RNN/MABGne2REkXWeWqpb2ZyeCoeqjB3JR1yi+JOyLFUgoIrN6mSxtY2tXD8/OxrPmnXwUyjg7l82mrMdFU6JVnJvgcq8Znc37c1Grv56atROCDXhg7NYwlpIlsrbjuJoJFnq5JY1PhRRFHEmMgaPgvuNyLNC7SXCy56I5riNJnVYVpe1e+AxDApdRVxRM48N47vhDHQ30EzoS5Uz8QQPtpQMkaAFdnXt+W+sX1aQ7E+Jt14kUM4FZrOk9vPW4EHqfy7ul+V3/G541lloaFuv579qrXUR/Zif7Piv+C2fpzywuFMvew==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=rBRqJKL/M1iXOPdcNjIyA36C98V6jMLeSuHR/kxoq/w=;
	h=date:mime-version:subject:message-id:from;

This series contains several minor fixes and cleanups for the
LeapRAID driver.

The first two patches reject negative poll queue counts and fix
MSI-X reply queue mapping for offline CPUs.

The remaining patches use SCSI result byte helpers, correct
structure member comments and reduce SCSI I/O log verbosity.

Changes in v2:
- Use set_host_byte() and set_status_byte() throughout the driver
  instead of manually encoding SCSI command results (Damien Le Moal).
- Remove the LLM disclosure from the commit message of patch 4
  (Damien Le Moal).
- Collect Reviewed-by tags from Damien Le Moal for patches 1, 2,
  4 and 5.

v1: https://lore.kernel.org/r/20261230083443.464248-1-doubled@leap-io-kernel.com/

Dongdong Hao (5):
  scsi: leapraid: Reject negative poll queue counts
  scsi: leapraid: Fix MSI-X CPU mapping
  scsi: leapraid: Use SCSI result byte helpers
  scsi: leapraid: Fix structure member comments
  scsi: leapraid: Reduce SCSI I/O log verbosity

 drivers/scsi/leapraid/leapraid.h      |  18 +++--
 drivers/scsi/leapraid/leapraid_func.c |  29 ++++---
 drivers/scsi/leapraid/leapraid_func.h |  11 ++-
 drivers/scsi/leapraid/leapraid_os.c   | 105 ++++++++++++++------------
 4 files changed, 89 insertions(+), 74 deletions(-)

-- 
2.25.1

