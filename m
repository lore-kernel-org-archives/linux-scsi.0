Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530600;
	b=bQ4CWQ8dpFy+KUjonp2hHIY+16CJrRlaTWUphNpoCSPxA4z1VPLSu15xglbt6Qvw+47a
	 Tu7055mrZ2HUnFcxmXVtG4qup9eHCOTqNWjjjtT3p0EPXrUfGARz7/eCL1Nip8PbCkfKS
	 k1/NnE8VAjbfOLXd0jxwPVSIcCbJrWxFuSgUUTVrzrap+74yMB/FlS3riSj8WjdliRItU
	 8w39+xLu8My1A59V2QcNWcQdTDe0ZrO2EFoCRFNiUuaIJb6B3Bkm5yjPe4gVk6MSNGI4D
	 AbRi7oBo4+Ijvb6fFfwIpub6Oh+TYtjI4Is0l3+5/MU0yzSUHhs6wbk49TCVWPbE04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n8CutcHohbKpXeDhQNS24wIIQ0uaeuOq0Prc77CTzbA=;
	b=E6DbwqT7+LXjLP/rhICX08y2gZgRO7ZT8LnOkRvV/rvo8LnJGS4OjC7dgbDolsAI5lCj
	 nq2eIVveLGrHByH7Kp8DcCHGS0o9u2CZUFIlpuimI1IT2Sd8fsgozAUvmC8F7SHQkv1GY
	 kfla2uqp5ump+vD+LF5OT8eWsAG5XDIUg7W4VUCiCtV8E7DCec3bp3qz+JeO03IEuwwea
	 OhQ1F9t7G0Xn5GHZU5AEtpf4slJRZyt4W/wAdD2GQebxy+go9KNj+MeXfYWBVrBTc/iS7
	 uSynoVjD5g2aGaOB2VX8h9ZOe8eDH0pJ+nPlrPYq0km9awvFvqK4FxbSBVJrKKzghig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yi1C5309;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D539606A33E;
	Thu, 17 Dec 2026 18:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yi1C5309
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6DF1F000DA;
	Thu, 17 Dec 2026 18:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530600;
	bh=n8CutcHohbKpXeDhQNS24wIIQ0uaeuOq0Prc77CTzbA=;
	h=From:To:Cc:Subject:Date;
	b=Yi1C5309zwCTdf5rvBS4hi/9wthVxYWFtRkWuWLyJqNQKOnn7RIAQC/mjPR5jQiUp
	 +yHXsYfKvSd1b7dsp5rs1hqcJAoKRB/Q6CxD6jMGSBUgQ+h1+eCmOw5StICQShWDbC
	 Vn+zdWHL6rKj4RDckA7VzctfrzQ2oENRjaodfDfAUvoar8IrHH4EbGAQOSxTLpJiXv
	 C9ht1uUuLtPPdwjR8aZVFJfDcopnTFgumzmNJgF23whbxhoZtJ/3AN4Xp1ooJRBX0L
	 KcMVzX1oLcYVdKyrym59MbtaUKBIWqS3beLsvjrMNg1ZVUcRDV+MgnR0mQjmcEqmUK
	 W37JlrEtds2EA==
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
Subject: [PATCH v3 00/12] scsi: Fix Critical and High issues reported by Sashiko
Date: Thu, 17 Dec 2026 18:01:41 +0000
Message-ID: <20261217180314.3449707-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

This v3 series reworks scsi_debug COMPARE AND WRITE zone state handling
so a miscompare leaves ZBC write pointers and zone states unchanged, and
updates the _base_build_nvme_prp() kernel-doc return description in
mpt3sas.

v2 => v3:
 - Rebase onto latest linux-next
 - scsi_debug (patch 1): split lockless LBA/length/write-protect checks
   into check_device_access_bounds(), validate ZBC write constraints
   under sdeb_meta_write_lock() without opening the zone early, and only
   open/advance the write pointer after comp_write_worker() succeeds
 - scsi_debug (patches 2-3): rebase onto updated patch 1
 - mpt3sas (patch 8): update _base_build_nvme_prp() kernel-doc to
   document the new int return value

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

 drivers/scsi/device_handler/scsi_dh_rdac.c |  4 ++
 drivers/scsi/mpt3sas/mpt3sas_base.c        | 22 +++++--
 drivers/scsi/mpt3sas/mpt3sas_base.h        |  4 +-
 drivers/scsi/mpt3sas/mpt3sas_config.c      |  6 +-
 drivers/scsi/mpt3sas/mpt3sas_ctl.c         |  7 +-
 drivers/scsi/scsi_debug.c                  | 75 +++++++++++++++++-----
 6 files changed, 92 insertions(+), 26 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

