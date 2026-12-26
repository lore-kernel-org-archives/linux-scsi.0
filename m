Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303916;
	b=KtNuXfZfTIZGNTh5/WEuza9G60K2TMlW5I2AqTUDOCHZnXEEYalL0ttFazvn3n1PYueM
	 ZnCLtjBe4rpJPmkZ1CmFcXAb79F0O6vvwd3K0U4yCENN3sC9ADRXR07Zw3k88DrDEP5Qq
	 cxelG34KAahjRyQWXN2QMMioFgkDldy7Y6wc4hksDilbGTlxDlJUcG3//kZqR2zEioULn
	 5AnZ/x6ZSbXZE4y7//iDV/Fngn3LVALzePKcTkq8n6jJNtC29wUrqtvXinEmZlzRbCukF
	 0gCbrz+e49RmEc7cAJpnf/juOwvlPFvATZKLariSQ0Voi9BATqWw4ZK/IcCZQnQkc+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303916;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Autocrypt:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=NKheV11ZN+r23Izln+4KzvyziiO5YYt1xqxOuhQM488=;
	b=vt20Q55n348CVT09cVTWdYPaoNfsKXs9rAEs06yvjNZ9LPl2l5MZ/m+3FZ6h5vh79bfP
	 Ha8Mbb4DZATEpuKkRpa070/uZXnHyVKyXpBD7VWwsTv9AaJpnNc1IEU2FLhxfBfYMjD+S
	 ORKThLqfVtwjWjc1Ac1gPNObBeu8fnFXlV5zq/bIi0KuLO1qiGG1HJabYzqloKL754n48
	 +z4PL0rXutFMi8cJ5AgRmhPx3GHIHiEb1isrlVtRnK4UJNUWGtGk60KipVcdwHszILWSw
	 dBV+evl8ftCeibnuvJRTUhRyQgbmCaE7QNObL5+g2H0x73NFYp8l58CHyt541U5nb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=HREM9xrc;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074CE606A31A;
	Sat, 26 Dec 2026 16:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=HREM9xrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798303913;
	bh=SwOYqUePlVZSzjY1k1Y4cfn+e2DTgH4ynVoCpfkMVvA=;
	h=Message-ID:Subject:From:To:Date:From;
	b=HREM9xrcJvp7DF41S2zmMhN+4GN5coemkFuYa+34NOnkM2zOZ31K1DjSx6Ma2/t29
	 Svx4GwV19jXzc0fjLKks7z1Nhcbev7ys5np9NgfTaHtOWCcO9qXb9WL/J+nJmw2jdA
	 kUwl+hnUTulRO17MHbhXHjnrDgR3yyONwpkuUsFg=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id BE55F1C0154;
	Sat, 26 Dec 2026 11:51:53 -0500 (EST)
Message-ID: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
Subject: [GIT PULL] SCSI updates for the 7.4+ merge window
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Andrew Morton <akpm@linux-foundation.org>, Linus Torvalds
	 <torvalds@linux-foundation.org>
Cc: linux-scsi <linux-scsi@vger.kernel.org>, linux-kernel
	 <linux-kernel@vger.kernel.org>
Date: Sat, 26 Dec 2026 11:51:53 -0500
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-=
misc

for you to fetch changes up to 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e:

  scsi: target: tmr: Fix inverted drain log message (2026-12-05 23:54:14 -0=
500)

----------------------------------------------------------------
The usual driver updates (ufs, target, ibmvfc, qla2xxx, mpi3mr) plus a
large number of mostly AI driven fixes.  The main core change this time
is the addition of native SCSI multipath as an alternative to dm-mp.
Theimplementation takes what NVME already does in its native multi-path
and make a library which can then be re-used by the SCSI version. This
has no performance impact on non-mp devices, but greatly improves path
handling on mp ones.  This also makes native mp setup much easier
because it can mostly be done in discovery without involving user space
to map the paths.  The main user-visitble difference is that multi-path
devices now appear as standard /dev/sdX instead of device mapper.

There's a couple of nasty merge conflicts. The scsi_devinfo.c one was
AI fixing a leak which no-longer exists because the 6d14b93c111a
("scsi: core: let procfs copy in writes") change that came from VFS
removed the allocation, so just revert the remnants of the bug fix.

The other is in target_core_transport.c which got a conflict with the
rdma tree moving to a sg list iterator when and AI bug fix spotted buf
didn't need to be checked for NULL, so you can again simply remove the
remnants of the AI bug fix.

----------------------------------------------------------------
Adri=C3=A1n Garc=C3=ADa Casado (1):
      scsi: libsas: Add __printf attribute to sas_ata_printk()

Andrew Gigena (1):
      scsi: ufs: qcom: dt-bindings: Classify sm8150-ufshc as standalone ICE

Andrew Luebke (1):
      scsi: aic79xx: Fix NULL pointer dereference in device reset

Andrew Stellman (2):
      scsi: target: iscsi: Fix the Discovery session opcode check
      scsi: target: iscsi: Free dropped Text commands on DataDigest errors

Bart Van Assche (9):
      scsi: BusLogic: Pass the host pointer directly to several functions
      scsi: BusLogic: Prepare for enabling lock context analysis
      scsi: core: Introduce scsi_cmd_needs_stu()
      scsi: core: Simplify scsi_eh_ready_devs()
      scsi: core: Clear UNIT ATTENTION conditions with TEST UNIT READY
      scsi: core: Escalate persistent UNIT ATTENTION conditions
      scsi: core: Limit retries of commands that receive UNIT ATTENTION
      scsi: ufs: mediatek: Use ARRAY_SIZE() instead of open-coding it
      scsi: ufs: core: Remove the DMA addresses from struct ufshcd_lrb

Boyan Liu (1):
      scsi: sd_zbc: Cap zone report count by buffer size

Brian Bunker (4):
      scsi: core: Move REPORT TARGET PORT GROUPS into the SCSI core
      scsi: core: Read the ALUA access state when a device is scanned
      scsi: core: Match ULDs to logical units in the ALUA unavailable state
      scsi: core: Restart the queue when unblocking a device set running

Brian Kao (3):
      scsi: ufs: core: Remove debugfs before removing SCSI host
      scsi: ufs: core: Defer debugfs init until after device init
      scsi: ufs: core: Add debugfs for PA TFS/FEC error counters

Changyul Lee (1):
      scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Ciro Iriarte (2):
      scsi: target: core: Parse APTPL res_type and res_scope as hex
      scsi: target: core: Compare all six ISID bytes when identifying a nex=
us

Dave Marquardt (11):
      scsi: ibmvfc: Fix IRQ leak and guard deregister on channel reg failur=
e
      scsi: ibmvfc: Fix stale rc and IRQ mapping leak in ibmvfc_register_ch=
annel()
      scsi: ibmvfc: Fix resource leaks on partial queue allocation failure
      scsi: ibmvfc: Add basic FPIN support
      scsi: ibmvfc: Add NOOP command support
      scsi: ibmvfc: Add FPIN extended flag and async sub-CRQ queue handle
      scsi: ibmvfc: Extend async event handlers for async sub-CRQ events
      scsi: ibmvfc: Add interrupt routine for asynchronous sub CRQ
      scsi: ibmvfc: Extend channel registration for async sub-CRQ
      scsi: ibmvfc: Register and use asynchronous sub CRQ for events
      scsi: ibmvfc: Handle extended FPIN events

Denis Ahrens (1):
      scsi: mvme16x: Enable 53c710 burst-8 hardware transfer mode

Dmitry Bogdanov (2):
      scsi: Revert "scsi: target: iscsi: Fix hang for aborted WRITE_PENDING=
 commands"
      scsi: target: iscsi: Fix hanging WRITE_PENDING commands

Dongdong Hao (1):
      scsi: leapraid: Fix init_cmd_priv error handling

Finn Thain (1):
      scsi: qla2xxx: Rework BUILD_BUG_ON() assertion

Geert Uytterhoeven (1):
      scsi: 53c700: Fix hostdata[] size on 64-bit

Giuseppe Piscitelli (2):
      scsi: scsi_debug: Drain target cleanup before module exit
      scsi: core: Balance the pseudo target reap reference

Guangshuo Li (2):
      scsi: wd719x: Fix potential firmware buffer leak on probe failure
      scsi: efct: Fix potential use-after-free on RQ setup failure

HOYOUNG SEO (5):
      scsi: ufs: core: Change the error check sequence for auto hibern8
      scsi: ufs: core: Clear saved errors in ufshcd_link_recovery()
      scsi: ufs: core: Add a helper for the system suspend callbacks
      scsi: ufs: core: Make ufshcd_wl_poweroff() behave like ufshcd_wl_susp=
end()
      scsi: ufs: core: Limit early link recovery in the error handler to ru=
ntime PM

Ian Rogers (2):
      scsi: lpfc: Fix format string and OOB copy in lpfc_read_object()
      scsi: pm8001: Fix abort completion status in pm8001_mpi_task_abort_re=
sp()

Ilia Snezhkov (2):
      scsi: ufs: mediatek: Skip PA_TXHSADAPTTYPE on pre-UniPro-1.8 hosts
      scsi: ufs: mediatek: Allow clock scaling when ufs_fde is absent

Imre Kaloz (2):
      scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian host=
s
      scsi: aic7xxx: Use default settings on the SGI O2 onboard controllers

Izaac Chong (1):
      scsi: fnic: Fix typo in kmem_cache creation error message

James Houghton (1):
      scsi: bsg: Don't copy sense data to user memory when canceled

Jesse Taube (1):
      scsi: qedf: Remove unesseary function call

Jia Jia (1):
      scsi: target: Validate REGISTER AND MOVE TransportID length

Johannes Thumshirn (1):
      scsi: trace: Print the CDL duration limit descriptor index

John Garry (29):
      scsi: core: Clear cmd->flags for terminal queuing error
      libmultipath: Add initial framework
      libmultipath: Add basic gendisk support
      libmultipath: Add path selection support
      libmultipath: Add bio handling
      libmultipath: Add support for mpath_device management
      libmultipath: Add delayed removal support
      libmultipath: Add sysfs helpers
      libmultipath: Add support for block device IOCTL
      libmultipath: Add mpath_bdev_getgeo()
      libmultipath: Add mpath_bdev_get_unique_id()
      scsi-multipath: introduce basic SCSI device support
      scsi-multipath: introduce scsi_device head structure
      scsi-multipath: provide sysfs link from to scsi_device
      scsi-multipath: support iopolicy
      scsi-multipath: clone each bio
      scsi-multipath: clear path when device is blocked
      scsi-multipath: revalidate paths upon device unblock
      scsi-multipath: failover handling
      scsi-multipath: provide callbacks for path state
      scsi-multipath: add scsi_mpath_{start,end}_request()
      scsi-multipath: update request for terminal request queuing error
      scsi-multipath: add delayed disk removal support
      scsi: sd: add multipath disk class
      scsi: sd: add multipath disk attr groups
      scsi: sd: support multipath disk
      scsi: sd: add mpath_dev file
      scsi: sd: add mpath_numa_nodes dev attribute
      scsi: sd: add mpath_queue_depth dev attribute

Joonhoe Kim (1):
      scsi: ufs: qcom: Reprogram ESI after a host controller reset

Kiwoong Kim (2):
      scsi: ufs: core: Skip ABORT TASK for device management commands
      scsi: ufs: mcq: Poll OCS after sq cleanup for device management comma=
nds

Kyle Mahlkuch (1):
      scsi: lpfc: Fix race conditions in ELS retry handling

Laurence Oberman (2):
      scsi: scsi_dh_alua: Set handler_data before alua_initialize()
      scsi: mpt3sas: Fix off-by-one in NVMe PRP list transfer size limit

Louis Sautier (1):
      scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Manish Rangankar (4):
      scsi: qla2xxx: Wait for session deletion before full-login LIP
      scsi: qla2xxx: Fix scan state machine race and IRQ-unsafe sp_unmap
      scsi: qla2xxx: Skip vport DPC processing during vport deletion
      scsi: qla2xxx: Add validation check for base vport index during delet=
e

Martin K. Petersen (Oracle) (10):
      Merge branch '7.4/scsi-queue' into 7.4/scsi-fixes
      Merge patch series "Recover from persistent UNIT ATTENTION conditions=
"
      Merge patch series "scsi: Bind sd to LUs in the ALUA unavailable stat=
e"
      Merge patch series "Add StarFive JHB100 soc UFS platform driver"
      Merge patch series "scsi: mpi3mr: Fix issues reported by Sashiko"
      Merge patch series "scsi: ufs: core: Add debugfs for PA TFS/FEC error=
 counters"
      Merge branch '7.4/scsi-fixes' into 7.5/scsi-staging
      Merge patch series "scsi: qla2xxx: Misc. Bug fixes"
      Merge patch series "Native SCSI Multipath support"
      Merge patch series "scsi: ibmvfc: make ibmvfc support FPIN messages"

Matt Wang (3):
      scsi: vmw_pvscsi: Add boundary check for cmd_map access
      scsi: vmw_pvscsi: Clamp on e->dataLen in pvscsi_complete_request()
      scsi: vmw_pvscsi: Add support for ARM64 architecture

Matthew Whitehead (1):
      scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Milan P. Gandhi (1):
      scsi: mpi3mr: Validate reply frame size bounds

Minda Chen (4):
      scsi: ufs: dt-bindings: starfive: Add UFS Host Controller for JHB100 =
SoC
      scsi: ufs: amd-versal2: Make PHY register DME attribute tables per-ca=
ll
      scsi: ufs: dwc: Rename amd-versal2 read/write PHY API and move to dwc=
 common file
      scsi: ufs: starfive: Add UFS support for StarFive JHB100 SoC

Nayeon Kim (1):
      scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure

Niklas Cassel (1):
      scsi: scsi_ioctl: Require write access for the depopulation commands

Nilesh Javali (9):
      scsi: qla2xxx: Update MAINTAINERS with new FC storage alias
      scsi: qla2xxx: Update few AENs for 29xx handling
      scsi: Revert "scsi: qla2xxx: Validate BSG request_len before reading =
vendor_cmd[]"
      scsi: qla2xxx: Fix double addition of fcport to gnl.fcport list
      scsi: qla2xxx: Validate vport before deletion
      scsi: qla2xxx: Fix use-after-free races during vport deletion
      scsi: qla2xxx: Re-acquire vport_slock and refresh tvp during vport DP=
C
      scsi: qla2xxx: Fix purex IOCB copy size on non-29xx adapters
      scsi: qla2xxx: Update version to 12.00.00.2610b1

Praneeth Balasubramanian (1):
      scsi: target: iscsi: Check for existing sessions only after authentic=
ation

Qiliang Yuan (2):
      scsi: target: alua: Free target port groups with kfree_rcu()
      scsi: target: alua: Hold tg_pt_gp_lock across the RTPG size check

Ranjan Kumar (20):
      scsi: mpi3mr: Fix out-of-bounds read of the BSG request
      scsi: mpi3mr: Fix integer wrap in BSG buffer entry lengths
      scsi: mpi3mr: Remove redundant BSG buffer length checks
      scsi: mpi3mr: Fix PRP list leak in BSG passthrough
      scsi: mpi3mr: Fix reposting of invalid reply address on the admin que=
ue
      scsi: mpi3mr: Fix endianness of device handles in BSG requests
      scsi: mpi3mr: Fix integer overflow in the HDB upload bounds check
      scsi: mpi3mr: Fix integer overflow in the log data size calculation
      scsi: mpi3mr: Queue DEVICE_INFO_CHANGED events to the bottom half aga=
in
      scsi: mpi3mr: Fix target device reference leaks
      scsi: mpi3mr: Fix the 32 bit shift when building the phy mask
      scsi: mpi3mr: Fix empty device list race in the all targets query
      scsi: mpi3mr: Fix the lowest phy number for phys 32 and above
      scsi: mpi3mr: Fix target private data use after free in BSG passthrou=
gh
      scsi: mpi3mr: Fix block_io accounting when a target is re-created dur=
ing BSG
      scsi: mpi3mr: Fix sense buffer use after free on BSG command completi=
on
      scsi: mpi3mr: Fix partly written and lost entries in the log data buf=
fer
      scsi: mpi3mr: Fix byte order handling in the NVMe passthrough command=
s
      scsi: mpi3mr: Fix byte order of the BSG status reply
      scsi: mpi3mr: Use the correct conversion for the diag buffer post req=
uest

Shao Mingyin (15):
      scsi: target: tcmu: Fix divide-by-zero in data_pages_per_blk store
      scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_s=
tore()
      scsi: target: Fix NULL pointer dereference in core_alua_do_port_trans=
ition()
      scsi: rdac: Keep the error status when controller lookup fails
      scsi: scsi_devinfo: Return an error when the proc write fails
      scsi: scsi_transport_fc: Reject truncated FPIN payloads
      scsi: target: iblock: Drop the dead kmap() NULL check
      scsi: target: core: Drop the dead kmap_local_page() NULL check
      scsi: core: proc: Use snprintf() for the host number
      scsi: ufs: Drop unreachable offset check
      scsi: core: Drop redundant VPD size check
      scsi: sd: Drop redundant nr_blocks store
      scsi: target: configfs: Preserve the error from fabric_make_np()
      scsi: target: tmr: Print ref_task_tag as unsigned
      scsi: target: tmr: Fix inverted drain log message

Shawn Lin (1):
      scsi: ufs: rockchip: Improve RX noise immunity

Stanislav Aleksandrov (1):
      scsi: ufs: dt-bindings: qcom,sc7180-ufshc: Add Halliday UFS

Stanley Jhu (10):
      scsi: ufs: core: Keep clock-gating hold on failed W-LUN runtime resum=
e
      scsi: ufs: core: Restore jiffies conversion of device management time=
outs
      scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
      scsi: ufs: sysfs: Propagate runtime PM resume errors
      scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
      scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors
      scsi: rpmb: core: Guard frame requests and teardown with mutex
      scsi: ufs: rpmb: Decouple device lifecycle from devres to avoid UAF
      scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus
      scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Tal Zussman (4):
      scsi: scsi_debug: Wrap around the store when zeroing a reset zone
      scsi: scsi_debug: Reset protection information on zone reset
      scsi: scsi_debug: Handle protection information for WRITE ATOMIC(16)
      scsi: scsi_debug: Generate protection information for writes without =
it

Terrence Adams (1):
      scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Tim Douglas (1):
      scsi: esp_scsi: Report the residual byte count

Torra Sowmya (1):
      scsi: sd: Remove unused zone append tracepoints

Tuo Li (1):
      scsi: megaraid_sas: Fix NULL pointer dereference in megasas_complete_=
cmd()

Tyrel Datwyler (2):
      scsi: ibmvfc: Fix potential clobbering of rc after failed irq setup
      scsi: ibmvfc: Fix potential NULL pointer dereference on failed queue =
allocation

Uwe Kleine-K=C3=B6nig (The Capable Hub) (1):
      scsi: Consistently define pci_device_ids using named initializers

Vincent YUE (1):
      scsi: mpt3sas: Register devices during SANITIZE

Weibin Liu (1):
      scsi: mpt3sas: Validate data_out size before SMP link-reset check

Weidong Wang (1):
      scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Xiangwu Lai (2):
      scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator
      scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable f=
ails

Yehyeong Lee (2):
      scsi: target: iscsi: Run the Time2Retain handler in process context
      scsi: xen: scsiback: Disable the IRQ before draining in-flight reques=
ts

Yingjie Wang (2):
      scsi: bsg: Report synchronous data copyback failures
      scsi: bsg: Report io_uring data copyback failures

Yu Zhang (2):
      scsi: target: Fix demo-mode dynamic ACL dev-entry UAF vs LUN teardown
      scsi: target: alua: Fix list corruption in core_alua_free_tg_pt_gp()

Yuanhe Shu (1):
      scsi: target: Verify the iSCSI ISID is null-terminated

Zhu Jun (1):
      scsi: myrs: Put the SCSI device after logging a physical event

Ziheng Wei (1):
      scsi: 53c700: Fix invalid frees in m68k driver remove paths

yong liu (1):
      scsi: target: core: Disable protection processing for zero-block tran=
sfers

 .../devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml |    4 +
 .../devicetree/bindings/ufs/qcom,ufs.yaml          |   11 +-
 .../bindings/ufs/starfive,jhb100-ufs.yaml          |   81 ++
 MAINTAINERS                                        |    8 +-
 drivers/misc/rpmb-core.c                           |   20 +-
 drivers/scsi/3w-9xxx.c                             |   12 +-
 drivers/scsi/3w-xxxx.c                             |    6 +-
 drivers/scsi/53c700.c                              |    2 +-
 drivers/scsi/BusLogic.c                            |   99 +-
 drivers/scsi/BusLogic.h                            |    3 +-
 drivers/scsi/Kconfig                               |   23 +-
 drivers/scsi/Makefile                              |    1 +
 drivers/scsi/a100u2w.c                             |    6 +-
 drivers/scsi/a4000t.c                              |    5 +-
 drivers/scsi/aacraid/linit.c                       |  144 +--
 drivers/scsi/advansys.c                            |   20 +-
 drivers/scsi/aha1542.c                             |    2 -
 drivers/scsi/aic7xxx/aic79xx_core.c                |    4 +-
 drivers/scsi/aic7xxx/aic79xx_osm.h                 |   26 +-
 drivers/scsi/aic7xxx/aic7xxx_core.c                |   10 +-
 drivers/scsi/aic7xxx/aic7xxx_pci.c                 |   20 +-
 drivers/scsi/aic7xxx/aiclib.h                      |    8 +-
 drivers/scsi/aic94xx/aic94xx_init.c                |   20 +-
 drivers/scsi/am53c974.c                            |    3 +-
 drivers/scsi/bvme6000_scsi.c                       |    3 +-
 drivers/scsi/ch.c                                  |    6 +-
 drivers/scsi/csiostor/csio_init.c                  |    4 +-
 drivers/scsi/device_handler/scsi_dh_alua.c         |   72 +-
 drivers/scsi/device_handler/scsi_dh_rdac.c         |    6 +-
 drivers/scsi/dmx3191d.c                            |    6 +-
 drivers/scsi/elx/efct/efct_driver.c                |    6 +-
 drivers/scsi/elx/efct/efct_hw_queues.c             |    9 +-
 drivers/scsi/esas2r/esas2r_main.c                  |   31 +-
 drivers/scsi/esp_scsi.c                            |    6 +-
 drivers/scsi/fnic/fnic_main.c                      |    2 +-
 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c             |    4 +-
 drivers/scsi/hpsa.c                                |  118 +--
 drivers/scsi/hptiop.c                              |   66 +-
 drivers/scsi/ibmvscsi/Makefile                     |    1 +
 drivers/scsi/ibmvscsi/ibmvfc-core.c                | 1021 ++++++++++++++++=
++--
 drivers/scsi/ibmvscsi/ibmvfc.h                     |   69 ++
 drivers/scsi/ibmvscsi/ibmvfc_kunit.c               |  584 +++++++++++
 drivers/scsi/initio.c                              |   12 +-
 drivers/scsi/ipr.c                                 |  310 +++---
 drivers/scsi/leapraid/leapraid_os.c                |   10 +-
 drivers/scsi/libfc/fc_rport.c                      |    9 +-
 drivers/scsi/libsas/sas_ata.c                      |    1 +
 drivers/scsi/lpfc/lpfc_els.c                       |   29 +-
 drivers/scsi/lpfc/lpfc_hbadisc.c                   |   11 +-
 drivers/scsi/lpfc/lpfc_sli.c                       |    8 +-
 drivers/scsi/megaraid.c                            |   11 +-
 drivers/scsi/megaraid/megaraid_sas_base.c          |    6 +-
 drivers/scsi/mpi3mr/mpi3mr.h                       |   13 +
 drivers/scsi/mpi3mr/mpi3mr_app.c                   |  246 +++--
 drivers/scsi/mpi3mr/mpi3mr_fw.c                    |   38 +-
 drivers/scsi/mpi3mr/mpi3mr_os.c                    |   82 +-
 drivers/scsi/mpi3mr/mpi3mr_transport.c             |   34 +-
 drivers/scsi/mpt3sas/mpt3sas_base.c                |   16 +-
 drivers/scsi/mpt3sas/mpt3sas_ctl.c                 |   18 +-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c               |   30 +-
 drivers/scsi/mvme16x_scsi.c                        |    4 +-
 drivers/scsi/mvsas/mv_init.c                       |   86 +-
 drivers/scsi/myrs.c                                |    2 +
 drivers/scsi/pm8001/pm8001_defs.h                  |    1 +
 drivers/scsi/pm8001/pm8001_hwi.c                   |    7 +-
 drivers/scsi/pm8001/pm8001_init.c                  |  258 +++--
 drivers/scsi/pm8001/pm80xx_hwi.c                   |   13 +-
 drivers/scsi/pmcraid.c                             |    7 +-
 drivers/scsi/qedf/qedf_main.c                      |    1 -
 drivers/scsi/qla1280.c                             |   22 +-
 drivers/scsi/qla2xxx/qla_attr.c                    |    6 +
 drivers/scsi/qla2xxx/qla_bsg.c                     |   57 +-
 drivers/scsi/qla2xxx/qla_def.h                     |    1 -
 drivers/scsi/qla2xxx/qla_gs.c                      |   28 +-
 drivers/scsi/qla2xxx/qla_init.c                    |   40 +-
 drivers/scsi/qla2xxx/qla_isr.c                     |   16 +-
 drivers/scsi/qla2xxx/qla_mid.c                     |   34 +-
 drivers/scsi/qla2xxx/qla_os.c                      |   32 +-
 drivers/scsi/qla2xxx/qla_target.c                  |    5 +-
 drivers/scsi/qla2xxx/qla_target.h                  |    9 +-
 drivers/scsi/qla2xxx/qla_version.h                 |    4 +-
 drivers/scsi/scsi.c                                |   15 +-
 drivers/scsi/scsi_bsg.c                            |   18 +-
 drivers/scsi/scsi_debug.c                          |   96 +-
 drivers/scsi/scsi_devinfo.c                        |    5 +-
 drivers/scsi/scsi_error.c                          |  255 ++++-
 drivers/scsi/scsi_ioctl.c                          |   16 +-
 drivers/scsi/scsi_lib.c                            |   86 +-
 drivers/scsi/scsi_multipath.c                      |  691 +++++++++++++
 drivers/scsi/scsi_proc.c                           |    8 +-
 drivers/scsi/scsi_scan.c                           |  119 ++-
 drivers/scsi/scsi_sysfs.c                          |   24 +-
 drivers/scsi/scsi_trace.c                          |    8 +
 drivers/scsi/scsi_transport_fc.c                   |    3 +
 drivers/scsi/sd.c                                  |  612 +++++++++++-
 drivers/scsi/sd.h                                  |    3 +
 drivers/scsi/sd_trace.h                            |   84 --
 drivers/scsi/sd_zbc.c                              |   12 +-
 drivers/scsi/stex.c                                |   97 +-
 drivers/scsi/sym53c8xx_2/sym_glue.c                |   62 +-
 drivers/scsi/vmw_pvscsi.c                          |   57 +-
 drivers/scsi/wd719x.c                              |    7 +
 drivers/scsi/zorro7xx.c                            |    5 +-
 drivers/target/iscsi/cxgbit/cxgbit_target.c        |    5 +-
 drivers/target/iscsi/iscsi_target.c                |   43 +-
 drivers/target/iscsi/iscsi_target_erl0.c           |   20 +-
 drivers/target/iscsi/iscsi_target_erl0.h           |    1 +
 drivers/target/iscsi/iscsi_target_erl1.c           |    8 -
 drivers/target/iscsi/iscsi_target_login.c          |    1 +
 drivers/target/iscsi/iscsi_target_nego.c           |    6 +-
 drivers/target/target_core_alua.c                  |   45 +-
 drivers/target/target_core_configfs.c              |   16 +-
 drivers/target/target_core_device.c                |   18 +-
 drivers/target/target_core_fabric_configfs.c       |    4 +-
 drivers/target/target_core_fabric_lib.c            |   11 +
 drivers/target/target_core_iblock.c                |    2 -
 drivers/target/target_core_pr.c                    |   55 +-
 drivers/target/target_core_pr.h                    |    1 +
 drivers/target/target_core_sbc.c                   |    6 +
 drivers/target/target_core_tmr.c                   |    6 +-
 drivers/target/target_core_tpg.c                   |   10 +-
 drivers/target/target_core_transport.c             |    8 +-
 drivers/target/target_core_user.c                  |    5 +
 drivers/ufs/core/ufs-debugfs.c                     |  252 ++++-
 drivers/ufs/core/ufs-debugfs.h                     |    2 +
 drivers/ufs/core/ufs-hwmon.c                       |   12 +-
 drivers/ufs/core/ufs-mcq.c                         |   34 +
 drivers/ufs/core/ufs-rpmb.c                        |  104 +-
 drivers/ufs/core/ufs-sysfs.c                       |   67 +-
 drivers/ufs/core/ufs_bsg.c                         |    4 +-
 drivers/ufs/core/ufshcd-priv.h                     |    5 +
 drivers/ufs/core/ufshcd.c                          |  168 ++--
 drivers/ufs/host/Kconfig                           |   13 +
 drivers/ufs/host/Makefile                          |    1 +
 drivers/ufs/host/ufs-amd-versal2.c                 |   85 +-
 drivers/ufs/host/ufs-mediatek.c                    |   51 +-
 drivers/ufs/host/ufs-qcom.c                        |   12 +-
 drivers/ufs/host/ufs-qcom.h                        |    2 +
 drivers/ufs/host/ufs-rockchip.c                    |    1 +
 drivers/ufs/host/ufs-starfive.c                    |  283 ++++++
 drivers/ufs/host/ufshcd-dwc.c                      |   61 ++
 drivers/ufs/host/ufshcd-dwc.h                      |   20 +
 drivers/ufs/host/ufshcd-pci.c                      |    4 +-
 drivers/xen/xen-scsiback.c                         |    3 +
 include/linux/multipath.h                          |  156 +++
 include/linux/rpmb.h                               |    3 +
 include/scsi/scsi_cmnd.h                           |   16 +-
 include/scsi/scsi_device.h                         |   11 +
 include/scsi/scsi_driver.h                         |    4 +
 include/scsi/scsi_host.h                           |    4 +
 include/scsi/scsi_multipath.h                      |  129 +++
 include/scsi/scsi_proto.h                          |    6 +
 include/target/iscsi/iscsi_target_core.h           |    3 +
 include/target/target_core_base.h                  |    1 +
 include/ufs/ufshcd.h                               |    9 -
 include/ufs/unipro.h                               |    9 +-
 lib/Kconfig                                        |    6 +
 lib/Makefile                                       |    2 +
 lib/multipath.c                                    |  948 ++++++++++++++++=
++
 159 files changed, 7560 insertions(+), 1554 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/ufs/starfive,jhb100-u=
fs.yaml
 create mode 100644 drivers/scsi/ibmvscsi/ibmvfc_kunit.c
 create mode 100644 drivers/scsi/scsi_multipath.c
 delete mode 100644 drivers/scsi/sd_trace.h
 create mode 100644 drivers/ufs/host/ufs-starfive.c
 create mode 100644 include/linux/multipath.h
 create mode 100644 include/scsi/scsi_multipath.h
 create mode 100644 lib/multipath.c

Regards,

James
