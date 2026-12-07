Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641068;
	b=b3eSSs78g38vCXUQxqrEzMYwFuQ0TFn1iWNAHHoUMVvmtSXSbcsIJYEFvqDKj3Zqd4qz
	 18i3mOg9117rQP8SZAsZzRymoRGs0Tf9XYh1v48zY0z/KMiM8RLKNdOK+n9ACFQLdLS1J
	 k1iYoDq01v4Ek5Ob1eEkdYVMDAxEMZPRiiZdAByQoHzLNaQFek48G/tXa27563FaetUDJ
	 1WsZQs4uMvH6qiYuCc67aLx2lpsaidZkeZa+E7VgYXY3z6TXegDNlHjsqNIWgrOW0t8gZ
	 o+cRUBLrAiBMnWUASZTTmO8H1fgh110KASxU0kixmpCfL2uSd6slF61p02Db/pkGo8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nt7kCn0tYIOrWFS+3m1XZelgRQqH5ZrjJ6CFmDj6yyU=;
	b=NwuDF4TMykBNlXUTCwAltOyXrEhhDmqKnmb6lAMhsfQ7Osq4QtsNDBxJXS1USCkyxJJo
	 lvvEY/9bhQdsGA1qU2xzL/HmX1cO5B+Wp5gdqDzOvH7kt2x6m5LHHHHKurpo3fK2FXScv
	 LAbITvW3/IUumBKnsh29OxQ8kKEhoPIID384ypFnQiMrK4FfTZYjpPKWGUVyklz6/1ip4
	 sLEK+r7I/5JmJNhzDDAKhmWi0riF1X0Hg9blFTFIk/YZevO9RsaBXWMM+A9JKDbBVCigf
	 v0X/+ghasNcXVij9MYbyWGypFBzQVsu6XvKYK0wcJVqITmpw2/m4BH8FH+neImDLbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv7PTSMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6545E606A31D;
	Mon,  7 Dec 2026 10:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv7PTSMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0AB21F00A07;
	Mon,  7 Dec 2026 10:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641067;
	bh=nt7kCn0tYIOrWFS+3m1XZelgRQqH5ZrjJ6CFmDj6yyU=;
	h=From:To:Cc:Subject:Date;
	b=mv7PTSMcVjxHmA50+lp2nSP/kaKtAObTFxYTquWxDiMFtCVzouOf9pYTVsz9cjtM3
	 EvUBSj+2qhsggftGAKkxdfg/S+DWNZqvLwaHJWVATEnGk7oBi8hQENiRzhDMq7lOyx
	 4j0dA/aRzWBOYNH3mQRU9CzgCK8xXbe9ZPRTPDD1phNGO9cyIuhWDa5FC4z+frcnou
	 maWJVSX6pt6CZGYJcDdif8WCxGCJ/NiqQ0dt2ma328bUSXap2WwenVCKuZ7AdHW5hr
	 3DcIpO9CSNNBIKgZvWVhH5nAXQWuGGtiGlCPYRAa/48N1uTQd36DRjV7kFeXwmsXre
	 nF4aZS17S/BBw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Chaitra P B <chaitra.basappa@broadcom.com>,
	Chandra Seetharaman <sekharan@us.ibm.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Douglas Gilbert <dgilbert@interlog.com>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@SteelEye.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-scsi@vger.kernel.org,
	Louis Sautier <sautier.louis@gmail.com>,
	MPT-FusionLinux.pdl@avagotech.com,
	MPT-FusionLinux.pdl@broadcom.com,
	Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>
Subject: [PATCH 00/10] scsi: Fix 10 critical bugs across scsi_debug, mpt3sas, and scsi_dh_rdac
Date: Mon,  7 Dec 2026 10:56:41 +0000
Message-ID: <20261207105742.2643076-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series addresses ten critical issues across scsi_debug, mpt3sas,
and scsi_dh_rdac, grouped by driver.  The fixes cover write-access and
short-transfer handling, LBA range overflow and bounds checks, NVMe PRP
construction, diag buffer use-after-free, trigger stack bounds, and
RDAC attach error handling and length validation.

Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Chaitra P B <chaitra.basappa@broadcom.com>
Cc: Chandra Seetharaman <sekharan@us.ibm.com>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Douglas Gilbert <dgilbert@interlog.com>
Cc: Hannes Reinecke <hare@kernel.org>
Cc: James Bottomley <James.Bottomley@SteelEye.com>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-scsi@vger.kernel.org
Cc: Louis Sautier <sautier.louis@gmail.com>
Cc: MPT-FusionLinux.pdl@avagotech.com
Cc: MPT-FusionLinux.pdl@broadcom.com
Cc: Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>
Cc: Ranjan Kumar <ranjan.kumar@broadcom.com>
Cc: Sathya Prakash <sathya.prakash@broadcom.com>
Cc: Sreekanth Reddy <sreekanth.reddy@broadcom.com>
Cc: Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>

Lee Jones (10):
  scsi: scsi_debug: Mark COMPARE AND WRITE as a write access
  scsi: scsi_debug: Abort COMPARE AND WRITE on short data-out fetch
  scsi: scsi_debug: Prevent integer overflow in LBA range checks
  scsi: scsi_debug: Bound LBA in map_state() to backing store size
  scsi: mpt3sas: Advance prp_entry_dma by prp_size in
    _base_build_nvme_prp()
  scsi: mpt3sas: Do not skip second data page in _base_build_nvme_prp()
  scsi: mpt3sas: Clear diag_buffer pointer after freeing on resize
  scsi: mpt3sas: Clamp trigger entry counts before copying to stack
    pages
  scsi: scsi_dh_rdac: Validate array_uniq_id_len against UNIQUE_ID_LEN
  scsi: scsi_dh_rdac: Unlink dh_data from controller list on attach
    failure

 drivers/scsi/device_handler/scsi_dh_rdac.c |  4 +++
 drivers/scsi/mpt3sas/mpt3sas_base.c        |  5 +--
 drivers/scsi/mpt3sas/mpt3sas_config.c      |  6 ++--
 drivers/scsi/mpt3sas/mpt3sas_ctl.c         |  1 +
 drivers/scsi/scsi_debug.c                  | 38 ++++++++++++++++------
 5 files changed, 39 insertions(+), 15 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

