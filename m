Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908352;
	b=s9ocpUWnaU8TuU8VJBQtrUMyG4+7HQq86h5rH8fMunPUimkxYkQrnBHUe9hd0CfMn2KZ
	 vdHBByyKqFn1JCBs+F+tm7xTpn+PMmg7CzqNCu7StwXgmoteAURUEF0JM4COUkQcYe+KF
	 jnR6kfYvzOs4bt06hFx9Dp16DjogsIgn3vXwn/u4D7JYCVT8YDdKlN7DtON8gvSdYDB3W
	 h/AVwGR/o9Mu31x2dN611D21KTk/W788VmTUzHMBD/knrb9xK6PN8NFNQByTU2saBzoYP
	 tvQU1ETROVz3CisvrWhCJR5SHIOAuoX/N7ozyUdKDLMnsRUelCFsziA3OOoyCUd809A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pvID1B34ECTx0XnatJM2ExoE7m+bKefSt+55WeBr52s=;
	b=boQnZLqQOdpWB+VhJejv17nbV4CVGRSNU1aJLqt2p44l4/LotCpu6NS4RDh7QEDSrhDy
	 u7gf5ZJq7LiJ6DnpJ0I3ZOfc7ksG0CWclb45DioQ67wuqelGwhsH+iWEayWwbvMswlhd+
	 yKdFP/5USrNxybcEAMRZkAz1XEwnPXgLp4Oi4bX6mf+o8ERSr5wjTMFXEpg38JHYV4BH/
	 Pr4r/FEuqLrpjPo7URvZcdzCBnr9cZ40qq8FborAi+WMs//dT7fpOV5Zzuf8/ZSmwaU4f
	 SvM4z4yU4EZzG3IVVBLTHOL9x4Jbf1NGj7mfttG3kHAmN3LclVlrCGs/BWnTnUJF0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X99v4MAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D20A606A31A;
	Thu, 10 Dec 2026 13:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X99v4MAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95A91F0092B;
	Thu, 10 Dec 2026 13:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908352;
	bh=pvID1B34ECTx0XnatJM2ExoE7m+bKefSt+55WeBr52s=;
	h=From:To:Cc:Subject:Date;
	b=X99v4MAGeS6Qig7nG9L84B6GN8ww02A4bkqdNXQ3dOtn5b55SfvvGwZPsUo16KdiR
	 06PD527yP3nPkd677/lCLoOGnaIM17nKMP0vbnLN3hDDOwjLwW6GoUafJyAkzuq9jz
	 XDgarINqfp3bYaDLtfoGFUy+/EqSTWpp079PqfdDrEoW5vedPmpPmQW1da2CL0rZr8
	 kslQA2ZIpMu8f6rqereGzHstSpJ0lFEf/y4B+21/DTVAHeyJaQCAUYsBRQXhZIQqod
	 L6B7EcnwibGrBLuoQlwcdDxPYmKGwF92FAqErjiTPwqQMoARxUYE8KWeR14yN5D6MZ
	 md1roOjg6qmcA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bart Van Assche <bvanassche@acm.org>,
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
Subject: [PATCH v2 00/12] scsi: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 13:11:09 +0000
Message-ID: <20261210131226.2354828-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This series addresses twelve Critical and High severity bugs across
scsi_debug, mpt3sas, and scsi_dh_rdac, rebased onto scsi/for-next.  The
fixes cover COMPARE AND WRITE write-protect and short-fetch handling,
LBA integer overflow and thin-provisioning bounds checks, NVMe PRP
stride, chaining, and PCIe SGL bounds validation, diag buffer UAF and
trigger entry stack bounds, and RDAC WWID bounds and attach error
cleanup.

v1 => v2:
 - Fix prp_entry_phys -> prp_entry_dma typo in the commit message of
   patch 05 and collect Acked-by from Arnd Bergmann
 - Add two mpt3sas follow-ups suggested by Bart Van Assche: only insert
   a PRP chain entry when more data pages remain (patch 07) and bounds-
   check NVMe encapsulated transfers against the PCIe SGL buffer size
   with error propagation (patch 08)
 - Rebase onto scsi/for-next (which already includes commit
   46846939d5f3 ("scsi: scsi_dh_rdac: Move err = SCSI_DH_OK into else
   branch"))

Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Bart Van Assche <bvanassche@acm.org>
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

Lee Jones (12):
  scsi: scsi_debug: Mark COMPARE AND WRITE as a write access
  scsi: scsi_debug: Abort COMPARE AND WRITE on short data-out fetch
  scsi: scsi_debug: Prevent integer overflow in LBA range checks
  scsi: scsi_debug: Bound LBA in map_state() to backing store size
  scsi: mpt3sas: Advance prp_entry_dma by prp_size in
    _base_build_nvme_prp()
  scsi: mpt3sas: Do not skip second data page in _base_build_nvme_prp()
  scsi: mpt3sas: Only insert PRP chain entry when more data pages remain
  scsi: mpt3sas: Reject NVMe encapsulated transfers exceeding PCIe SGL
    buffer
  scsi: mpt3sas: Clear diag_buffer pointer after freeing on resize
  scsi: mpt3sas: Clamp trigger entry counts before copying to stack
    pages
  scsi: scsi_dh_rdac: Validate array_uniq_id_len against UNIQUE_ID_LEN
  scsi: scsi_dh_rdac: Unlink dh_data from controller list on attach
    failure

 drivers/scsi/device_handler/scsi_dh_rdac.c |  4 +++
 drivers/scsi/mpt3sas/mpt3sas_base.c        | 20 +++++++++---
 drivers/scsi/mpt3sas/mpt3sas_base.h        |  3 +-
 drivers/scsi/mpt3sas/mpt3sas_config.c      |  6 ++--
 drivers/scsi/mpt3sas/mpt3sas_ctl.c         |  7 +++-
 drivers/scsi/scsi_debug.c                  | 38 ++++++++++++++++------
 6 files changed, 58 insertions(+), 20 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

