Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927395;
	b=IBuHOU6JXcggjXCFHVR4TDYQS82SeGm+UHezerWEKQ7++6i57kKXA5uk4PsZ8ePnarfZ
	 IwMB2v1UwnDtzpBtVbFGa1kEFqYJ7Fw4g24AEuJTFqkg3XCSlBvTFWAjtqcl2XLCUvJhA
	 4j5UwAYGS5f79QijxK9treQFlK/cSCQz5Gj6Tj7qXmuaExGz8E4ZQK4n7Ep7Y/Z7g0h6q
	 vNiH7RMzGXWRu3zA0CQ1FwpExBwrLRByQcpl8hh5Kv+erRaa4Dz2fURuW+vFfLhkXveGq
	 gspxQkuavb6c3nZ35+CS9mHVx8PagELBeGj94AMbuKbSiZITmzJcbqk3mdVWHFwiEfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927395;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Autocrypt:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=E554fhedMGnpRlybVSVv/EyaWsHpjgJMDNfPrAJ31ZU=;
	b=BLOaqy52yNxMVNM3DMahMcRmme2f+bBIKRQPskmLSQ1VYmEFqhhbifCJsAjlfdyCq/or
	 jXG+d2nqYhD8rgrrw/12iuqGO4U33ONkpkG7qWypfY5PX/W7E1ottaQGpZEJ/2klCm1s4
	 f4g5v3xJ2jEPv5V3rNsJAWrC4KkFCgPZM4fV5tZHIZKWrWzlj4wu0EZGd+sVUtkFRdFX4
	 vK9+Yll7XdoitQA80peo1N982II9wfQhMRf8Od6m5TkmXEKzzOcQcWqwlt5PCZiZjCSzl
	 EB56+b5XYQN32Vsr5svrvuPG+29K1i1ATpJ02NlwTgUsrda/qWBGVjtLXSpW2IDJFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=oVxTTWeG;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8B1606A31C;
	Sun, 29 Nov 2026 04:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8B1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=oVxTTWeG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1795927392;
	bh=S/z7wAFpf2lLMmEOLeADDPRmF0TCmfoucmi0M5KU1C0=;
	h=Message-ID:Subject:From:To:Date:From;
	b=oVxTTWeG5AGGBNSdySAPkscLeOGRnhgdtPrlLnkfI8RCmTHWGXPcEn9dUjppMJHuw
	 Uf4UNvdwuy8TPPNUgPbGYwUCZNB3TQa/6Mnar124iAFdslSA0Qt9re7vMWgFNiGVQD
	 wxk73MLhM5P3qYj/GBAibqnTYE6s3MY3uAd0omx4=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 9682A1C0132;
	Sat, 28 Nov 2026 23:43:12 -0500 (EST)
Message-ID: <170a0b5727e8d1807ac3da1c26e7e8b103d177e4.camel@HansenPartnership.com>
Subject: [GIT PULL] SCSI fixes for 7.4-rc4+
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Andrew Morton <akpm@linux-foundation.org>, Linus Torvalds
	 <torvalds@linux-foundation.org>
Cc: linux-scsi <linux-scsi@vger.kernel.org>, linux-kernel
	 <linux-kernel@vger.kernel.org>
Date: Sat, 28 Nov 2026 23:43:11 -0500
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

The following changes since commit e550f2b2b4aab4c5f12db89d04d8978ce4ed7b4e=
:

  scsi: mpi3mr: Validate reply frame size bounds (2026-11-08 22:36:12 -0500=
)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-=
fixes

for you to fetch changes up to efd68f17acca65f581b9f2fa9ba50c8643ab544d:

  scsi: mpt3sas: Validate data_out size before SMP link-reset check (2026-1=
1-20 21:20:18 -0500)

----------------------------------------------------------------
Bug fixes, mostly in drivers.  The only core change is to add service
action in to the SCSI ioctl to support ATA depopulation.  The largest
driver fix is in ufs (decouple device lifecycle from devres) and the
next largest is in the target code (compare all six ISID bytes
identifying nexus) in the persistent reservation path.

----------------------------------------------------------------
Changyul Lee (1):
      scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Ciro Iriarte (1):
      scsi: target: core: Compare all six ISID bytes when identifying a nex=
us

Kyle Mahlkuch (1):
      scsi: lpfc: Fix race conditions in ELS retry handling

Laurence Oberman (2):
      scsi: scsi_dh_alua: Set handler_data before alua_initialize()
      scsi: mpt3sas: Fix off-by-one in NVMe PRP list transfer size limit

Louis Sautier (1):
      scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Niklas Cassel (1):
      scsi: scsi_ioctl: Require write access for the depopulation commands

Stanley Jhu (4):
      scsi: rpmb: core: Guard frame requests and teardown with mutex
      scsi: ufs: rpmb: Decouple device lifecycle from devres to avoid UAF
      scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus
      scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Terrence Adams (1):
      scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Weibin Liu (1):
      scsi: mpt3sas: Validate data_out size before SMP link-reset check

Weidong Wang (1):
      scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Xiangwu Lai (2):
      scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator
      scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable f=
ails

Yehyeong Lee (1):
      scsi: target: iscsi: Run the Time2Retain handler in process context

yong liu (1):
      scsi: target: core: Disable protection processing for zero-block tran=
sfers

 drivers/misc/rpmb-core.c                   | 20 ++++++-
 drivers/scsi/ch.c                          |  6 ++-
 drivers/scsi/device_handler/scsi_dh_alua.c |  9 +++-
 drivers/scsi/libfc/fc_rport.c              |  9 ++--
 drivers/scsi/lpfc/lpfc_els.c               | 29 ++++++++---
 drivers/scsi/lpfc/lpfc_hbadisc.c           | 11 +++-
 drivers/scsi/mpt3sas/mpt3sas_base.c        | 16 +++---
 drivers/scsi/mpt3sas/mpt3sas_ctl.c         | 18 +++++--
 drivers/scsi/mpt3sas/mpt3sas_scsih.c       | 26 +++++++--
 drivers/scsi/pm8001/pm8001_defs.h          |  1 +
 drivers/scsi/pm8001/pm8001_init.c          | 15 +++---
 drivers/scsi/pm8001/pm80xx_hwi.c           | 13 +++--
 drivers/scsi/scsi_ioctl.c                  | 16 +++++-
 drivers/target/iscsi/iscsi_target.c        | 14 ++++-
 drivers/target/iscsi/iscsi_target_erl0.c   | 20 +++++--
 drivers/target/iscsi/iscsi_target_erl0.h   |  1 +
 drivers/target/iscsi/iscsi_target_login.c  |  1 +
 drivers/target/target_core_fabric_lib.c    |  9 ++--
 drivers/target/target_core_pr.c            | 46 ++++++++++++++--
 drivers/target/target_core_pr.h            |  1 +
 drivers/target/target_core_sbc.c           |  6 +++
 drivers/target/target_core_transport.c     |  2 +-
 drivers/ufs/core/ufs-rpmb.c                | 84 ++++++++++++++++----------=
----
 drivers/ufs/host/ufs-mediatek.c            | 21 +++++++-
 drivers/ufs/host/ufshcd-pci.c              |  4 +-
 include/linux/rpmb.h                       |  3 ++
 include/target/iscsi/iscsi_target_core.h   |  3 ++
 27 files changed, 304 insertions(+), 100 deletions(-)

With full diff below.

Regards,

James

---

diff --git a/drivers/misc/rpmb-core.c b/drivers/misc/rpmb-core.c
index ecf14acf230a..0fda893dd74d 100644
--- a/drivers/misc/rpmb-core.c
+++ b/drivers/misc/rpmb-core.c
@@ -45,6 +45,8 @@ EXPORT_SYMBOL_GPL(rpmb_dev_put);
  * @rsp:	rpmb response frames
  * @rsp_len:	length of rpmb response frames in bytes
  *
+ * Context: Might sleep.
+ *
  * Returns: < 0 on failure
  */
 int rpmb_route_frames(struct rpmb_dev *rdev, u8 *req,
@@ -53,6 +55,10 @@ int rpmb_route_frames(struct rpmb_dev *rdev, u8 *req,
 	if (!req || !req_len || !rsp || !rsp_len)
 		return -EINVAL;
=20
+	guard(mutex)(&rdev->lock);
+	if (!rdev->descr.route_frames)
+		return -ENODEV;
+
 	return rdev->descr.route_frames(rdev->dev.parent, req, req_len,
 					rsp, rsp_len);
 }
@@ -62,6 +68,7 @@ static void rpmb_dev_release(struct device *dev)
 {
 	struct rpmb_dev *rdev =3D to_rpmb_dev(dev);
=20
+	mutex_destroy(&rdev->lock);
 	ida_free(&rpmb_ida, rdev->id);
 	kfree(rdev->descr.dev_id);
 	kfree(rdev);
@@ -123,8 +130,9 @@ EXPORT_SYMBOL_GPL(rpmb_interface_unregister);
  * rpmb_dev_unregister() - unregister RPMB partition from the RPMB subsyst=
em
  * @rdev: the rpmb device to unregister
  *
- * This function should be called from the release function of the
- * underlying device used when the RPMB device was registered.
+ * This function should be called from the remove or unbind callback of th=
e
+ * underlying device used when the RPMB device was registered, never from
+ * a device release callback.
  *
  * Returns: < 0 on failure
  */
@@ -133,6 +141,12 @@ int rpmb_dev_unregister(struct rpmb_dev *rdev)
 	if (!rdev)
 		return -EINVAL;
=20
+	scoped_guard(mutex, &rdev->lock) {
+		if (!rdev->descr.route_frames)
+			return 0;
+		rdev->descr.route_frames =3D NULL;
+	}
+
 	device_del(&rdev->dev);
=20
 	rpmb_dev_put(rdev);
@@ -164,6 +178,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 	rdev =3D kzalloc_obj(*rdev);
 	if (!rdev)
 		return ERR_PTR(-ENOMEM);
+	mutex_init(&rdev->lock);
 	rdev->descr =3D *descr;
 	rdev->descr.dev_id =3D kmemdup(descr->dev_id, descr->dev_id_len,
 				     GFP_KERNEL);
@@ -194,6 +209,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 err_free_dev_id:
 	kfree(rdev->descr.dev_id);
 err_free_rdev:
+	mutex_destroy(&rdev->lock);
 	kfree(rdev);
 	return ERR_PTR(ret);
 }
diff --git a/drivers/scsi/ch.c b/drivers/scsi/ch.c
index b2c9fb71c9e0..390425671a3a 100644
--- a/drivers/scsi/ch.c
+++ b/drivers/scsi/ch.c
@@ -952,11 +952,15 @@ static void ch_remove(struct scsi_device *sd)
 	scsi_changer *ch =3D dev_get_drvdata(dev);
=20
 	spin_lock(&ch_index_lock);
-	idr_remove(&ch_index_idr, ch->minor);
+	idr_replace(&ch_index_idr, NULL, ch->minor);
 	dev_set_drvdata(dev, NULL);
 	spin_unlock(&ch_index_lock);
=20
 	device_destroy(&ch_sysfs_class, MKDEV(SCSI_CHANGER_MAJOR, ch->minor));
+
+	spin_lock(&ch_index_lock);
+	idr_remove(&ch_index_idr, ch->minor);
+	spin_unlock(&ch_index_lock);
 	scsi_device_put(ch->device);
 	kref_put(&ch->ref, ch_destroy);
 }
diff --git a/drivers/scsi/device_handler/scsi_dh_alua.c b/drivers/scsi/devi=
ce_handler/scsi_dh_alua.c
index 87ac0a6d63e5..84ff3aed2c46 100644
--- a/drivers/scsi/device_handler/scsi_dh_alua.c
+++ b/drivers/scsi/device_handler/scsi_dh_alua.c
@@ -1233,13 +1233,20 @@ static int alua_bus_attach(struct scsi_device *sdev=
)
 	INIT_LIST_HEAD(&h->node);
=20
 	mutex_init(&h->init_mutex);
+	/*
+	 * alua_rtpg_queue() only queues an RTPG when sdev->handler_data
+	 * points at this alua_dh_data, so set it before alua_initialize()
+	 * otherwise the initial RTPG issued from alua_check_vpd() is
+	 * silently dropped and sdev->access_state is never populated.
+	 */
+	sdev->handler_data =3D h;
 	err =3D alua_initialize(sdev, h);
 	if (err !=3D SCSI_DH_OK && err !=3D SCSI_DH_DEV_OFFLINED)
 		goto failed;
=20
-	sdev->handler_data =3D h;
 	return SCSI_DH_OK;
 failed:
+	sdev->handler_data =3D NULL;
 	kfree(h);
 	return err;
 }
diff --git a/drivers/scsi/libfc/fc_rport.c b/drivers/scsi/libfc/fc_rport.c
index c25979d96808..7b093854462e 100644
--- a/drivers/scsi/libfc/fc_rport.c
+++ b/drivers/scsi/libfc/fc_rport.c
@@ -550,10 +550,11 @@ static void fc_rport_enter_ready(struct fc_rport_priv=
 *rdata)
=20
 	FC_RPORT_DBG(rdata, "Port is Ready\n");
=20
-	kref_get(&rdata->kref);
-	if (rdata->event =3D=3D RPORT_EV_NONE &&
-	    !queue_work(rport_event_queue, &rdata->event_work))
-		kref_put(&rdata->kref, fc_rport_destroy);
+	if (rdata->event =3D=3D RPORT_EV_NONE) {
+		kref_get(&rdata->kref);
+		if (!queue_work(rport_event_queue, &rdata->event_work))
+			kref_put(&rdata->kref, fc_rport_destroy);
+	}
=20
 	rdata->event =3D RPORT_EV_READY;
 }
diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 804aa7509b69..8d5bf2510d7a 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -4477,18 +4477,35 @@ lpfc_issue_els_edc(struct lpfc_vport *vport, uint8_=
t retry)
 void
 lpfc_cancel_retry_delay_tmo(struct lpfc_vport *vport, struct lpfc_nodelist=
 *nlp)
 {
-	struct lpfc_work_evt *evtp;
+	struct lpfc_hba *phba =3D vport->phba;
+	struct lpfc_work_evt *evtp =3D &nlp->els_retry_evt;
+	struct lpfc_nodelist *arg_ndlp =3D NULL;
+	unsigned long flags;
=20
 	if (!test_and_clear_bit(NLP_DELAY_TMO, &nlp->nlp_flag))
 		return;
 	timer_delete_sync(&nlp->nlp_delayfunc);
 	nlp->nlp_last_elscmd =3D 0;
-	if (!list_empty(&nlp->els_retry_evt.evt_listp)) {
-		list_del_init(&nlp->els_retry_evt.evt_listp);
-		/* Decrement nlp reference count held for the delayed retry */
-		evtp =3D &nlp->els_retry_evt;
-		lpfc_nlp_put((struct lpfc_nodelist *)evtp->evt_arg1);
+
+	/*
+	 * If retry event is queued, remove it under lock and consume
+	 * its payload to prevent double-put. The event holds a reference
+	 * to the nodelist that must be released exactly once.
+	 */
+	spin_lock_irqsave(&phba->hbalock, flags);
+	if (!list_empty(&evtp->evt_listp)) {
+		list_del_init(&evtp->evt_listp);
+		/* Take local copy and clear to prevent reuse */
+		arg_ndlp =3D (struct lpfc_nodelist *)evtp->evt_arg1;
+		evtp->evt_arg1 =3D NULL;
+		smp_wmb(); /* Ensure NULL visible before unlock */
 	}
+	spin_unlock_irqrestore(&phba->hbalock, flags);
+
+	/* Drop the event-held reference outside the lock */
+	if (arg_ndlp)
+		lpfc_nlp_put(arg_ndlp);
+
 	if (test_and_clear_bit(NLP_NPR_2B_DISC, &nlp->nlp_flag)) {
 		if (vport->num_disc_nodes) {
 			if (vport->port_state < LPFC_VPORT_READY) {
diff --git a/drivers/scsi/lpfc/lpfc_hbadisc.c b/drivers/scsi/lpfc/lpfc_hbad=
isc.c
index 57cdd669928c..b447b9acfe7b 100644
--- a/drivers/scsi/lpfc/lpfc_hbadisc.c
+++ b/drivers/scsi/lpfc/lpfc_hbadisc.c
@@ -840,12 +840,21 @@ lpfc_work_list_done(struct lpfc_hba *phba)
 	while (!list_empty(&phba->work_list)) {
 		list_remove_head((&phba->work_list), evtp, typeof(*evtp),
 				 evt_listp);
+		/*
+		 * The ELS retry event can be requeued by lpfc_els_retry_delay()
+		 * as soon as hbalock is dropped. Consume the payload within the
+		 * hbalock to prevent reuse or double-put.
+		 */
+		if (evtp->evt =3D=3D LPFC_EVT_ELS_RETRY) {
+			ndlp =3D (struct lpfc_nodelist *)(evtp->evt_arg1);
+			evtp->evt_arg1 =3D NULL;
+		}
 		spin_unlock_irq(&phba->hbalock);
 		hba_pci_err =3D test_bit(HBA_PCI_ERR, &phba->bit_flags);
 		free_evt =3D 1;
 		switch (evtp->evt) {
 		case LPFC_EVT_ELS_RETRY:
-			ndlp =3D (struct lpfc_nodelist *) (evtp->evt_arg1);
+			/* ndlp was already captured under hbalock */
 			if (!hba_pci_err) {
 				lpfc_els_retry_delay_handler(ndlp);
 				free_evt =3D 0; /* evt is part of ndlp */
diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt=
3sas_base.c
index 1af25a22611a..3df792a906c1 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -3264,11 +3264,8 @@ _base_assign_reply_queues(struct MPT3SAS_ADAPTER *io=
c)
 				goto fall_back;
 			}
=20
-			for_each_cpu_and(cpu, mask, cpu_online_mask) {
-				if (cpu >=3D ioc->cpu_msix_table_sz)
-					break;
+			for_each_cpu(cpu, mask)
 				ioc->cpu_msix_table[cpu] =3D reply_q->msix_index;
-			}
 		}
 		return;
 	}
@@ -8410,15 +8407,18 @@ int
 mpt3sas_base_attach(struct MPT3SAS_ADAPTER *ioc)
 {
 	int r, i, rc;
-	int cpu_id, last_cpu_id =3D 0;
=20
 	dinitprintk(ioc, ioc_info(ioc, "%s\n", __func__));
=20
 	/* setup cpu_msix_table */
 	ioc->cpu_count =3D num_online_cpus();
-	for_each_online_cpu(cpu_id)
-		last_cpu_id =3D cpu_id;
-	ioc->cpu_msix_table_sz =3D last_cpu_id + 1;
+	/*
+	 * Allocate an entry for every possible CPU, because
+	 * _base_get_msix_index() indexes the table with
+	 * raw_smp_processor_id(), which can be a CPU brought online after
+	 * the adapter was attached.
+	 */
+	ioc->cpu_msix_table_sz =3D nr_cpu_ids;
 	ioc->cpu_msix_table =3D kzalloc(ioc->cpu_msix_table_sz, GFP_KERNEL);
 	ioc->reply_queue_count =3D 1;
 	if (!ioc->cpu_msix_table) {
diff --git a/drivers/scsi/mpt3sas/mpt3sas_ctl.c b/drivers/scsi/mpt3sas/mpt3=
sas_ctl.c
index 8bb947004885..b069dd384ed7 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_ctl.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
@@ -57,9 +57,13 @@
 #include <linux/io.h>
 #include <linux/uaccess.h>
=20
+#include <scsi/sas.h>
+
 #include "mpt3sas_base.h"
 #include "mpt3sas_ctl.h"
=20
+/* PHY operation byte in an SMP PHY Control request */
+#define SMP_PHY_CONTROL_OP_OFFSET	10
=20
 static struct fasync_struct *async_queue;
 static DECLARE_WAIT_QUEUE_HEAD(ctl_poll_wait);
@@ -959,13 +963,17 @@ _ctl_do_mpt_command(struct MPT3SAS_ADAPTER *ioc, stru=
ct mpt3_ioctl_command karg,
 		Mpi2SmpPassthroughRequest_t *smp_request =3D
 		    (Mpi2SmpPassthroughRequest_t *)mpi_request;
 		u8 *data;
+		bool immediate;
=20
 		if (!ioc->multipath_on_hba) {
 			/* ioc determines which port to use */
 			smp_request->PhysicalPort =3D 0xFF;
 		}
-		if (smp_request->PassthroughFlags &
-		    MPI2_SMP_PT_REQ_PT_FLAGS_IMMEDIATE)
+
+		immediate =3D smp_request->PassthroughFlags &
+			    MPI2_SMP_PT_REQ_PT_FLAGS_IMMEDIATE;
+
+		if (immediate)
 			data =3D (u8 *)&smp_request->SGL;
 		else {
 			if (unlikely(data_out =3D=3D NULL)) {
@@ -978,7 +986,11 @@ _ctl_do_mpt_command(struct MPT3SAS_ADAPTER *ioc, struc=
t mpt3_ioctl_command karg,
 			data =3D data_out;
 		}
=20
-		if (data[1] =3D=3D 0x91 && (data[10] =3D=3D 1 || data[10] =3D=3D 2)) {
+		if ((immediate ||
+		     data_out_sz >=3D SMP_PHY_CONTROL_OP_OFFSET + 1) &&
+		    data[1] =3D=3D SMP_PHY_CONTROL &&
+		    (data[10] =3D=3D PHY_FUNC_LINK_RESET ||
+		     data[10] =3D=3D PHY_FUNC_HARD_RESET)) {
 			ioc->ioc_link_reset_in_progress =3D 1;
 			ioc->ignore_loginfos =3D 1;
 		}
diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mp=
t3sas_scsih.c
index a77bbc3d2b66..04255286a2a6 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -57,6 +57,14 @@
=20
 #include "mpt3sas_base.h"
=20
+/*
+ * Largest NVMe transfer whose PRP list fits in one NVME_PRP_PAGE_SIZE
+ * buffer (last entry reserved for the chain pointer) for any buffer
+ * offset: (4096 / 8 - 1) * 4096 =3D 2 MiB - 4 KiB.
+ */
+#define MPT3SAS_NVME_MAX_XFER \
+	((NVME_PRP_PAGE_SIZE / NVME_PRP_SIZE - 1) * NVME_PRP_PAGE_SIZE)
+
 #define RAID_CHANNEL 1
=20
 #define PCIE_CHANNEL 2
@@ -2741,14 +2749,22 @@ scsih_sdev_configure(struct scsi_device *sdev, stru=
ct queue_limits *lim)
 		/*
 		 * The HBA firmware passes the NVMe drive's MDTS
 		 * (Maximum Data Transfer Size) up to the driver. However,
-		 * the driver hardcodes a 4K buffer size for the PRP list,
-		 * accommodating at most 512 entries. This strictly limits
-		 * the maximum supported NVMe I/O transfer to 2 MiB.
+		 * the driver hardcodes a 4K buffer size for the PRP list.
+		 * base_make_prp_nvme() reserves the last slot of that page
+		 * for a chain pointer, leaving 511 data PRP entries, and
+		 * PRP1 in the main message frame covers the first, possibly
+		 * partial, page.
+		 *
+		 * A transfer that is not page aligned spans one more page
+		 * than its length implies, so a 2 MiB I/O starting at a
+		 * non-zero page offset needs 512 list entries and overruns
+		 * the PRP buffer by one. Limit transfers to 511 pages, which
+		 * fits the PRP list for any starting offset.
 		 *
 		 * Cap max_hw_sectors to the smaller of the drive's reported
-		 * MDTS or the 2 MiB driver limit to prevent kernel oopses.
+		 * MDTS or the driver limit to prevent kernel oopses.
 		 */
-		lim->max_hw_sectors =3D SZ_2M >> SECTOR_SHIFT;
+		lim->max_hw_sectors =3D MPT3SAS_NVME_MAX_XFER >> SECTOR_SHIFT;
 		if (pcie_device->nvme_mdts)
 			lim->max_hw_sectors =3D min(lim->max_hw_sectors,
 					pcie_device->nvme_mdts >> SECTOR_SHIFT);
diff --git a/drivers/scsi/pm8001/pm8001_defs.h b/drivers/scsi/pm8001/pm8001=
_defs.h
index a9605ca317f3..9b37a76d8b74 100644
--- a/drivers/scsi/pm8001/pm8001_defs.h
+++ b/drivers/scsi/pm8001/pm8001_defs.h
@@ -178,6 +178,7 @@ enum port_type {
 #define	PM8001_MAX_INB_NUM	 64
 #define	PM8001_MAX_OUTB_NUM	 64
 #define	PM8001_CAN_QUEUE	 508	/* SCSI Queue depth */
+#define	PM8001_PRE_VECTORS	 1	/* non-affinitized housekeeping vector */
=20
 /* Inbound/Outbound queue size */
 #define IOMB_SIZE_SPC		64
diff --git a/drivers/scsi/pm8001/pm8001_init.c b/drivers/scsi/pm8001/pm8001=
_init.c
index 5af81c73a8f8..b1788788b7ed 100644
--- a/drivers/scsi/pm8001/pm8001_init.c
+++ b/drivers/scsi/pm8001/pm8001_init.c
@@ -104,8 +104,9 @@ static void pm8001_map_queues(struct Scsi_Host *shost)
 	struct pm8001_hba_info *pm8001_ha =3D sha->lldd_ha;
 	struct blk_mq_queue_map *qmap =3D &shost->tag_set.map[HCTX_TYPE_DEFAULT];
=20
-	if (pm8001_ha->number_of_intr > 1) {
-		blk_mq_map_hw_queues(qmap, &pm8001_ha->pdev->dev, 1);
+	if (pm8001_ha->number_of_intr > PM8001_PRE_VECTORS) {
+		blk_mq_map_hw_queues(qmap, &pm8001_ha->pdev->dev,
+				     PM8001_PRE_VECTORS);
 		return;
 	}
=20
@@ -977,10 +978,11 @@ static u32 pm8001_setup_msix(struct pm8001_hba_info *=
pm8001_ha)
 		 * include in the affinity spreading.
 		 */
 		struct irq_affinity desc =3D {
-			.pre_vectors =3D 1,
+			.pre_vectors =3D PM8001_PRE_VECTORS,
 		};
 		rc =3D pci_alloc_irq_vectors_affinity(
-				pm8001_ha->pdev, 2, PM8001_MAX_MSIX_VEC,
+				pm8001_ha->pdev, PM8001_PRE_VECTORS + 1,
+				PM8001_MAX_MSIX_VEC,
 				PCI_IRQ_MSIX | PCI_IRQ_AFFINITY, &desc);
 	}
=20
@@ -1183,8 +1185,9 @@ static int pm8001_pci_probe(struct pci_dev *pdev,
=20
 	PM8001_CHIP_DISP->chip_post_init(pm8001_ha);
=20
-	if (pm8001_ha->number_of_intr > 1) {
-		shost->nr_hw_queues =3D pm8001_ha->number_of_intr - 1;
+	if (pm8001_ha->number_of_intr > PM8001_PRE_VECTORS) {
+		shost->nr_hw_queues =3D pm8001_ha->number_of_intr -
+				      PM8001_PRE_VECTORS;
 		/*
 		 * For now, ensure we're not sent too many commands by setting
 		 * host_tagset. This is also required if we start using request
diff --git a/drivers/scsi/pm8001/pm80xx_hwi.c b/drivers/scsi/pm8001/pm80xx_=
hwi.c
index d2572dd66071..1d4f5ee861c1 100644
--- a/drivers/scsi/pm8001/pm80xx_hwi.c
+++ b/drivers/scsi/pm8001/pm80xx_hwi.c
@@ -4328,14 +4328,19 @@ static int check_enc_sat_cmd(struct sas_task *task)
 	return ret;
 }
=20
-static u32 pm80xx_chip_get_q_index(struct sas_task *task)
+static u32 pm80xx_chip_get_q_index(struct pm8001_hba_info *pm8001_ha,
+				   struct sas_task *task)
 {
 	struct request *rq =3D sas_task_find_rq(task);
=20
 	if (!rq)
 		return 0;
=20
-	return blk_mq_unique_tag_to_hwq(blk_mq_unique_tag(rq));
+	if (pm8001_ha->number_of_intr > PM8001_PRE_VECTORS)
+		return blk_mq_unique_tag_to_hwq(blk_mq_unique_tag(rq)) +
+		       PM8001_PRE_VECTORS;
+
+	return 0;
 }
=20
 /**
@@ -4371,7 +4376,7 @@ static int pm80xx_chip_ssp_io_req(struct pm8001_hba_i=
nfo *pm8001_ha,
 	ssp_cmd.ssp_iu.efb_prio_attr |=3D (task->ssp_task.task_attr & 7);
 	memcpy(ssp_cmd.ssp_iu.cdb, task->ssp_task.cmd->cmnd,
 		       task->ssp_task.cmd->cmd_len);
-	q_index =3D pm80xx_chip_get_q_index(task);
+	q_index =3D pm80xx_chip_get_q_index(pm8001_ha, task);
=20
 	/* Check if encryption is set */
 	if (pm8001_ha->chip->encrypt &&
@@ -4510,7 +4515,7 @@ static int pm80xx_chip_sata_req(struct pm8001_hba_inf=
o *pm8001_ha,
 	u32 opc =3D OPC_INB_SATA_HOST_OPSTART;
 	memset(&sata_cmd, 0, sizeof(sata_cmd));
=20
-	q_index =3D pm80xx_chip_get_q_index(task);
+	q_index =3D pm80xx_chip_get_q_index(pm8001_ha, task);
=20
 	if (task->data_dir =3D=3D DMA_NONE && !task->ata_task.use_ncq) {
 		ATAP =3D 0x04; /* no data*/
diff --git a/drivers/scsi/scsi_ioctl.c b/drivers/scsi/scsi_ioctl.c
index bf049d9cb719..91525103d074 100644
--- a/drivers/scsi/scsi_ioctl.c
+++ b/drivers/scsi/scsi_ioctl.c
@@ -300,7 +300,6 @@ bool scsi_cmd_allowed(unsigned char *cmd, bool open_for=
_write)
 	case GPCMD_VERIFY_10:
 	case VERIFY_16:
 	case REPORT_LUNS:
-	case SERVICE_ACTION_IN_16:
 	case RECEIVE_DIAGNOSTIC:
 	case MAINTENANCE_IN: /* also GPCMD_SEND_KEY, which is a write command */
 	case GPCMD_READ_BUFFER_CAPACITY:
@@ -330,6 +329,21 @@ bool scsi_cmd_allowed(unsigned char *cmd, bool open_fo=
r_write)
 	/* ZBC */
 	case ZBC_IN:
 		return true;
+	/*
+	 * The storage element depopulation commands share the opcode of the
+	 * read-only SERVICE ACTION IN(16) commands, but change the capacity
+	 * of the device and may destroy its data, so treat them as writing
+	 * commands.
+	 */
+	case SERVICE_ACTION_IN_16:
+		switch (cmd[1] & 0x1f) {
+		case SAI_REMOVE_ELEMENT_AND_TRUNCATE:
+		case SAI_RESTORE_ELEMENTS_AND_REBUILD:
+		case SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES:
+			return open_for_write;
+		default:
+			return true;
+		}
 	/* Basic writing commands */
 	case WRITE_6:
 	case WRITE_10:
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/isc=
si_target.c
index 03d618cd7672..2b4956f46c13 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -4485,8 +4485,8 @@ int iscsit_close_session(struct iscsit_session *sess,=
 bool can_sleep)
=20
 	/*
 	 * If any other processes are accessing this session pointer we must
-	 * wait until they have completed.  If we are in an interrupt (the
-	 * time2retain handler) and contain and active session usage count we
+	 * wait until they have completed.  If we are the Time2Retain work
+	 * (can_sleep is false) and contain and active session usage count we
 	 * restart the timer and exit.
 	 */
 	if (iscsit_check_session_usage_count(sess, can_sleep)) {
@@ -4516,6 +4516,16 @@ int iscsit_close_session(struct iscsit_session *sess=
, bool can_sleep)
 	sess->sess_ops =3D NULL;
 	spin_unlock_bh(&se_tpg->session_lock);
=20
+	/*
+	 * Neither the Time2Retain timer nor its work may outlive the session;
+	 * a work never runs twice at once, so this work finds a queued one.
+	 */
+	timer_delete_sync(&sess->time2retain_timer);
+	if (can_sleep)
+		cancel_work_sync(&sess->time2retain_work);
+	else
+		cancel_work(&sess->time2retain_work);
+
 	kfree(sess);
 	return 0;
 }
diff --git a/drivers/target/iscsi/iscsi_target_erl0.c b/drivers/target/iscs=
i/iscsi_target_erl0.c
index 24db6b07493e..036ddc1002f6 100644
--- a/drivers/target/iscsi/iscsi_target_erl0.c
+++ b/drivers/target/iscsi/iscsi_target_erl0.c
@@ -741,15 +741,17 @@ int iscsit_check_post_dataout(
 	}
 }
=20
-void iscsit_handle_time2retain_timeout(struct timer_list *t)
+void iscsit_time2retain_work(struct work_struct *work)
 {
-	struct iscsit_session *sess =3D timer_container_of(sess, t,
-							 time2retain_timer);
+	struct iscsit_session *sess =3D container_of(work, struct iscsit_session,
+						   time2retain_work);
 	struct iscsi_portal_group *tpg =3D sess->tpg;
 	struct se_portal_group *se_tpg =3D &tpg->tpg_se_tpg;
=20
 	spin_lock_bh(&se_tpg->session_lock);
-	if (sess->time2retain_timer_flags & ISCSI_TF_STOP) {
+	/* A stop after the timer fired takes ->time2retain_fired back. */
+	if (!atomic_xchg(&sess->time2retain_fired, 0) ||
+	    (sess->time2retain_timer_flags & ISCSI_TF_STOP)) {
 		spin_unlock_bh(&se_tpg->session_lock);
 		return;
 	}
@@ -769,6 +771,15 @@ void iscsit_handle_time2retain_timeout(struct timer_li=
st *t)
 	iscsit_close_session(sess, false);
 }
=20
+void iscsit_handle_time2retain_timeout(struct timer_list *t)
+{
+	struct iscsit_session *sess =3D timer_container_of(sess, t,
+							 time2retain_timer);
+
+	atomic_set(&sess->time2retain_fired, 1);
+	queue_work(system_dfl_wq, &sess->time2retain_work);
+}
+
 void iscsit_start_time2retain_handler(struct iscsit_session *sess)
 {
 	int tpg_active;
@@ -814,6 +825,7 @@ int iscsit_stop_time2retain_timer(struct iscsit_session=
 *sess)
 	timer_delete_sync(&sess->time2retain_timer);
=20
 	spin_lock(&se_tpg->session_lock);
+	atomic_set(&sess->time2retain_fired, 0);
 	sess->time2retain_timer_flags &=3D ~ISCSI_TF_RUNNING;
 	pr_debug("Stopped Time2Retain Timer for SID: %u\n",
 			sess->sid);
diff --git a/drivers/target/iscsi/iscsi_target_erl0.h b/drivers/target/iscs=
i/iscsi_target_erl0.h
index 2a877d13977d..f0e157b0a2f5 100644
--- a/drivers/target/iscsi/iscsi_target_erl0.h
+++ b/drivers/target/iscsi/iscsi_target_erl0.h
@@ -13,6 +13,7 @@ extern int iscsit_check_pre_dataout(struct iscsit_cmd *, =
unsigned char *);
 extern int iscsit_check_post_dataout(struct iscsit_cmd *, unsigned char *,=
 u8);
 extern void iscsit_start_time2retain_handler(struct iscsit_session *);
 extern void iscsit_handle_time2retain_timeout(struct timer_list *t);
+void iscsit_time2retain_work(struct work_struct *work);
 extern int iscsit_stop_time2retain_timer(struct iscsit_session *);
 extern void iscsit_connection_reinstatement_rcfr(struct iscsit_conn *);
 extern void iscsit_cause_connection_reinstatement(struct iscsit_conn *, in=
t);
diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/isc=
si/iscsi_target_login.c
index c282b6a70296..fda04eb15d3a 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -250,6 +250,7 @@ static int iscsi_login_zero_tsih_s1(
=20
 	timer_setup(&sess->time2retain_timer,
 		    iscsit_handle_time2retain_timeout, 0);
+	INIT_WORK(&sess->time2retain_work, iscsit_time2retain_work);
=20
 	ret =3D ida_alloc(&sess_ida, GFP_KERNEL);
 	if (ret < 0) {
diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/targe=
t_core_fabric_lib.c
index ad024009df56..ccfeba64518c 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -372,10 +372,11 @@ static bool iscsi_parse_pr_out_transport_id(
 			return false;
 		}
 		/*
-		 * The registration code reads the ISID as a C string,
-		 * and its first 8 bytes with get_unaligned_be64(), so
-		 * require 8 bytes after the separator and a NUL inside
-		 * the rest of the descriptor.
+		 * The registration code reads the ISID as a C string, so
+		 * require a NUL inside the rest of the descriptor.  Keep the
+		 * existing minimum of 8 bytes after the separator: a valid
+		 * ISID is twelve hex digits, and target_isid_to_bin() falls
+		 * back to the first eight characters of anything else.
 		 */
 		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
 			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port Transpo=
rtID\n");
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_p=
r.c
index ca1a2802aa22..0f2ff9d42150 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -19,6 +19,7 @@
 #include <linux/fcntl.h>
 #include <linux/fs.h>
 #include <linux/fs_struct.h>
+#include <linux/hex.h>
 #include <scsi/scsi_proto.h>
 #include <linux/unaligned.h>
=20
@@ -30,6 +31,28 @@
 #include "target_core_pr.h"
 #include "target_core_ua.h"
=20
+/*
+ * lio_sess_get_initiator_sid() prints the six ISID bytes as twelve hex
+ * digits, and iSCSI TransportIDs carry the same digits.  Convert all six
+ * bytes: reading the first eight digits as a big-endian u64 keeps only th=
e
+ * first four ISID bytes, so two sessions of one initiator that differ onl=
y
+ * in the qualifier, the usual case, would compare equal.  Text in any oth=
er
+ * format keeps the old conversion of its first eight characters, without
+ * reading past the end of a shorter string.
+ */
+u64 target_isid_to_bin(const char *isid)
+{
+	u8 bin[6];
+	char raw[8] =3D {};
+
+	if (strnlen(isid, 2 * sizeof(bin) + 1) =3D=3D 2 * sizeof(bin) &&
+	    !hex2bin(bin, isid, sizeof(bin)))
+		return get_unaligned_be48(bin);
+
+	memcpy(raw, isid, strnlen(isid, sizeof(raw)));
+	return get_unaligned_be64(raw);
+}
+
 /*
  * Used for Specify Initiator Ports Capable Bit (SPEC_I_PT)
  */
@@ -285,7 +308,11 @@ target_scsi2_reservation_reserve(struct se_cmd *cmd)
=20
 	dev->reservation_holder =3D sess;
 	dev->dev_reservation_flags |=3D DRF_SPC2_RESERVATIONS;
-	if (sess->sess_bin_isid !=3D 0) {
+	/*
+	 * An all-zero ISID converts to 0, so test whether the fabric has
+	 * ISIDs rather than the value.
+	 */
+	if (tpg->se_tpg_tfo->sess_get_initiator_sid) {
 		dev->dev_res_bin_isid =3D sess->sess_bin_isid;
 		dev->dev_reservation_flags |=3D DRF_SPC2_RESERVATIONS_WITH_ISID;
 	}
@@ -323,7 +350,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd =
*cmd, u32 pr_reg_type,
 			 * RESERVATION CONFLICT on some CDBs */
=20
 	if (isid_mismatch) {
-		registered_nexus =3D 0;
+		struct t10_pr_registration *pr_reg;
+
+		/*
+		 * Another I_T nexus of the holder's initiator.  DEF_PR_REG_ACTIVE
+		 * is shared by all of its sessions, so look for a registration
+		 * made through this one.
+		 */
+		pr_reg =3D core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
+		if (pr_reg) {
+			registered_nexus =3D 1;
+			core_scsi3_put_pr_reg(pr_reg);
+		}
 	} else {
 		struct se_dev_entry *se_deve;
=20
@@ -674,7 +712,7 @@ static struct t10_pr_registration *__core_scsi3_do_allo=
c_registration(
 	 * save it to the registration now.
 	 */
 	if (isid !=3D NULL) {
-		pr_reg->pr_reg_bin_isid =3D get_unaligned_be64(isid);
+		pr_reg->pr_reg_bin_isid =3D target_isid_to_bin(isid);
 		snprintf(pr_reg->pr_reg_isid, PR_REG_ISID_LEN, "%s", isid);
 		pr_reg->isid_present_at_reg =3D 1;
 	}
@@ -866,7 +904,7 @@ int core_scsi3_alloc_aptpl_registration(
 	 * SCSI Initiator Port, restore it now.
 	 */
 	if (isid !=3D NULL) {
-		pr_reg->pr_reg_bin_isid =3D get_unaligned_be64(isid);
+		pr_reg->pr_reg_bin_isid =3D target_isid_to_bin(isid);
 		snprintf(pr_reg->pr_reg_isid, PR_REG_ISID_LEN, "%s", isid);
 		pr_reg->isid_present_at_reg =3D 1;
 	}
diff --git a/drivers/target/target_core_pr.h b/drivers/target/target_core_p=
r.h
index b793c99637ab..4debfe4be4d6 100644
--- a/drivers/target/target_core_pr.h
+++ b/drivers/target/target_core_pr.h
@@ -72,6 +72,7 @@ extern void core_scsi3_free_pr_reg_from_nacl(struct se_de=
vice *,
 					     struct se_node_acl *);
 extern void core_scsi3_free_all_registrations(struct se_device *);
 extern unsigned char *core_scsi3_pr_dump_type(int);
+u64 target_isid_to_bin(const char *isid);
=20
 extern sense_reason_t target_scsi3_emulate_pr_in(struct se_cmd *);
 extern sense_reason_t target_scsi3_emulate_pr_out(struct se_cmd *);
diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_=
sbc.c
index 21f5cb86d70c..560e62cef7dd 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -721,6 +721,12 @@ sbc_check_prot(struct se_device *dev, struct se_cmd *c=
md, unsigned char protect,
 	if (sbc_set_prot_op_checks(protect, fabric_prot, pi_prot_type, is_write, =
cmd))
 		return TCM_INVALID_CDB_FIELD;
=20
+	if (!sectors) {
+		cmd->prot_op =3D TARGET_PROT_NORMAL;
+		cmd->prot_checks =3D 0;
+		pi_prot_type =3D TARGET_DIF_TYPE0_PROT;
+	}
+
 	cmd->prot_type =3D pi_prot_type;
 	cmd->prot_length =3D dev->prot_length * sectors;
=20
diff --git a/drivers/target/target_core_transport.c b/drivers/target/target=
_core_transport.c
index 927861c30afc..4629c9343bb6 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -419,7 +419,7 @@ void __transport_register_session(
 			memset(&buf[0], 0, PR_REG_ISID_LEN);
 			se_tpg->se_tpg_tfo->sess_get_initiator_sid(se_sess,
 					&buf[0], PR_REG_ISID_LEN);
-			se_sess->sess_bin_isid =3D get_unaligned_be64(&buf[0]);
+			se_sess->sess_bin_isid =3D target_isid_to_bin(buf);
 		}
=20
 		spin_lock_irqsave(&se_nacl->nacl_sess_lock, flags);
diff --git a/drivers/ufs/core/ufs-rpmb.c b/drivers/ufs/core/ufs-rpmb.c
index 65f2d71cf073..6803f3e62d78 100644
--- a/drivers/ufs/core/ufs-rpmb.c
+++ b/drivers/ufs/core/ufs-rpmb.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/slab.h>
 #include <linux/types.h>
 #include <linux/rpmb.h>
 #include <linux/string.h>
@@ -27,22 +28,19 @@
 #define UFS_RPMB_SEC_PROTOCOL		0xEC	/* JEDEC UFS application */
 #define UFS_RPMB_SEC_PROTOCOL_ID	0x01	/* JEDEC UFS RPMB protocol ID, CDB b=
yte3 */
=20
-static const struct bus_type ufs_rpmb_bus_type =3D {
-	.name =3D "ufs_rpmb",
-};
-
 /* UFS RPMB device structure */
 struct ufs_rpmb_dev {
 	u8 region_id;
 	struct device dev;
 	struct rpmb_dev *rdev;
-	struct ufs_hba *hba;
+	struct scsi_device *sdev;
 	struct list_head node;
 };
=20
-static int ufs_sec_submit(struct ufs_hba *hba, u16 spsp, void *buffer, siz=
e_t len, bool send)
+static int ufs_sec_submit(struct ufs_rpmb_dev *ufs_rpmb, u16 spsp,
+			  void *buffer, size_t len, bool send)
 {
-	struct scsi_device *sdev =3D hba->ufs_rpmb_wlun;
+	struct scsi_device *sdev =3D ufs_rpmb->sdev;
 	struct scsi_failure failure_defs[] =3D {
 		{
 			.sense_key =3D UNIT_ATTENTION,
@@ -62,6 +60,9 @@ static int ufs_sec_submit(struct ufs_hba *hba, u16 spsp, =
void *buffer, size_t le
 	};
 	u8 cdb[12] =3D { };
=20
+	if (!sdev || !scsi_device_online(sdev))
+		return -ENODEV;
+
 	cdb[0] =3D send ? SECURITY_PROTOCOL_OUT : SECURITY_PROTOCOL_IN;
 	cdb[1] =3D UFS_RPMB_SEC_PROTOCOL;
 	put_unaligned_be16(spsp, &cdb[2]);
@@ -74,13 +75,12 @@ static int ufs_sec_submit(struct ufs_hba *hba, u16 spsp=
, void *buffer, size_t le
=20
 /* UFS RPMB route frames implementation */
 static int ufs_rpmb_route_frames(struct device *dev, u8 *req, unsigned int=
 req_len, u8 *resp,
-					unsigned int resp_len)
+				 unsigned int resp_len)
 {
 	struct ufs_rpmb_dev *ufs_rpmb =3D dev_get_drvdata(dev);
 	struct rpmb_frame *frm_out =3D (struct rpmb_frame *)req;
 	bool need_result_read =3D true;
 	u16 req_type, protocol_id;
-	struct ufs_hba *hba;
 	int ret;
=20
 	if (!ufs_rpmb) {
@@ -88,8 +88,6 @@ static int ufs_rpmb_route_frames(struct device *dev, u8 *=
req, unsigned int req_l
 		return -ENODEV;
 	}
=20
-	hba =3D ufs_rpmb->hba;
-
 	/* req_resp is at the end of an RPMB frame. */
 	if (req_len < sizeof(*frm_out))
 		return -EINVAL;
@@ -122,7 +120,7 @@ static int ufs_rpmb_route_frames(struct device *dev, u8=
 *req, unsigned int req_l
=20
 	protocol_id =3D ufs_rpmb->region_id << 8 | UFS_RPMB_SEC_PROTOCOL_ID;
=20
-	ret =3D ufs_sec_submit(hba, protocol_id, req, req_len, true);
+	ret =3D ufs_sec_submit(ufs_rpmb, protocol_id, req, req_len, true);
 	if (ret) {
 		dev_err(dev, "Command failed with ret=3D%d\n", ret);
 		return ret;
@@ -133,7 +131,8 @@ static int ufs_rpmb_route_frames(struct device *dev, u8=
 *req, unsigned int req_l
=20
 		memset(frm_resp, 0, sizeof(*frm_resp));
 		put_unaligned_be16(RPMB_RESULT_READ, &frm_resp->req_resp);
-		ret =3D ufs_sec_submit(hba, protocol_id, resp, resp_len, true);
+		ret =3D ufs_sec_submit(ufs_rpmb, protocol_id, resp, resp_len,
+				     true);
 		if (ret) {
 			dev_err(dev, "Result read request failed with ret=3D%d\n", ret);
 			return ret;
@@ -141,7 +140,8 @@ static int ufs_rpmb_route_frames(struct device *dev, u8=
 *req, unsigned int req_l
 	}
=20
 	if (!ret) {
-		ret =3D ufs_sec_submit(hba, protocol_id, resp, resp_len, false);
+		ret =3D ufs_sec_submit(ufs_rpmb, protocol_id, resp, resp_len,
+				     false);
 		if (ret)
 			dev_err(dev, "Response read failed with ret=3D%d\n", ret);
 	}
@@ -151,23 +151,31 @@ static int ufs_rpmb_route_frames(struct device *dev, =
u8 *req, unsigned int req_l
=20
 static void ufs_rpmb_device_release(struct device *dev)
 {
-	struct ufs_rpmb_dev *ufs_rpmb =3D dev_get_drvdata(dev);
+	struct ufs_rpmb_dev *ufs_rpmb =3D
+		container_of(dev, struct ufs_rpmb_dev, dev);
=20
-	rpmb_dev_unregister(ufs_rpmb->rdev);
+	put_device(&ufs_rpmb->sdev->sdev_gendev);
+	kfree(ufs_rpmb);
 }
=20
 /* UFS RPMB device registration */
 int ufs_rpmb_probe(struct ufs_hba *hba)
 {
+	struct rpmb_descr descr =3D {
+		.type =3D RPMB_TYPE_UFS,
+		.route_frames =3D ufs_rpmb_route_frames,
+		.reliable_wr_count =3D hba->dev_info.rpmb_io_size,
+	};
+	struct scsi_device *sdev =3D hba->ufs_rpmb_wlun;
 	struct ufs_rpmb_dev *ufs_rpmb, *it, *tmp;
 	u8 dev_id[UFS_RPMB_ID_LEN];
 	struct rpmb_dev *rdev;
-	char *cid =3D NULL;
+	char *cid;
 	int region;
 	u32 cap;
 	int ret;
=20
-	if (!hba->ufs_rpmb_wlun || hba->dev_info.b_advanced_rpmb_en) {
+	if (!sdev || hba->dev_info.b_advanced_rpmb_en) {
 		dev_info(hba->dev, "Skip OP-TEE RPMB registration\n");
 		return -ENODEV;
 	}
@@ -178,26 +186,22 @@ int ufs_rpmb_probe(struct ufs_hba *hba)
 		return -EINVAL;
 	}
=20
-	struct rpmb_descr descr =3D {
-		.type =3D RPMB_TYPE_UFS,
-		.route_frames =3D ufs_rpmb_route_frames,
-		.reliable_wr_count =3D hba->dev_info.rpmb_io_size,
-	};
-
 	for (region =3D 0; region < ARRAY_SIZE(hba->dev_info.rpmb_region_size); r=
egion++) {
 		cap =3D hba->dev_info.rpmb_region_size[region];
 		if (!cap)
 			continue;
=20
-		ufs_rpmb =3D devm_kzalloc(hba->dev, sizeof(*ufs_rpmb), GFP_KERNEL);
+		ufs_rpmb =3D kzalloc_obj(*ufs_rpmb);
 		if (!ufs_rpmb) {
 			ret =3D -ENOMEM;
 			goto err_out;
 		}
=20
-		ufs_rpmb->hba =3D hba;
-		ufs_rpmb->dev.parent =3D &hba->ufs_rpmb_wlun->sdev_gendev;
-		ufs_rpmb->dev.bus =3D &ufs_rpmb_bus_type;
+		get_device(&sdev->sdev_gendev);
+
+		ufs_rpmb->sdev =3D sdev;
+		ufs_rpmb->region_id =3D region;
+		ufs_rpmb->dev.parent =3D &sdev->sdev_gendev;
 		ufs_rpmb->dev.release =3D ufs_rpmb_device_release;
 		dev_set_name(&ufs_rpmb->dev, "ufs_rpmb%d", region);
=20
@@ -207,16 +211,14 @@ int ufs_rpmb_probe(struct ufs_hba *hba)
 		ret =3D device_register(&ufs_rpmb->dev);
 		if (ret) {
 			dev_err(hba->dev, "Failed to register UFS RPMB device %d\n", region);
-			put_device(&ufs_rpmb->dev);
-			goto err_out;
+			goto err_put;
 		}
=20
 		/* Create unique ID by appending region number to device_id */
 		cid =3D kasprintf(GFP_KERNEL, "%s-R%d", hba->dev_info.device_id, region)=
;
 		if (!cid) {
-			device_unregister(&ufs_rpmb->dev);
 			ret =3D -ENOMEM;
-			goto err_out;
+			goto err_unreg;
 		}
=20
 		blake2b(NULL, 0, cid, strlen(cid), dev_id, UFS_RPMB_ID_LEN);
@@ -227,29 +229,30 @@ int ufs_rpmb_probe(struct ufs_hba *hba)
=20
 		/* Register RPMB device */
 		rdev =3D rpmb_dev_register(&ufs_rpmb->dev, &descr);
+		kfree(cid);
 		if (IS_ERR(rdev)) {
 			dev_err(hba->dev, "Failed to register UFS RPMB device.\n");
-			device_unregister(&ufs_rpmb->dev);
 			ret =3D PTR_ERR(rdev);
-			goto err_out;
+			goto err_unreg;
 		}
=20
-		kfree(cid);
-		cid =3D NULL;
-
 		ufs_rpmb->rdev =3D rdev;
-		ufs_rpmb->region_id =3D region;
-
 		list_add_tail(&ufs_rpmb->node, &hba->rpmbs);
=20
 		dev_info(hba->dev, "UFS RPMB region %d registered (capacity=3D%u)\n", re=
gion, cap);
 	}
=20
 	return 0;
+
+err_unreg:
+	device_unregister(&ufs_rpmb->dev);
+	goto err_out;
+err_put:
+	put_device(&ufs_rpmb->dev);
 err_out:
-	kfree(cid);
 	list_for_each_entry_safe(it, tmp, &hba->rpmbs, node) {
 		list_del(&it->node);
+		rpmb_dev_unregister(it->rdev);
 		device_unregister(&it->dev);
 	}
=20
@@ -269,6 +272,7 @@ void ufs_rpmb_remove(struct ufs_hba *hba)
 		dev_info(hba->dev, "Removing UFS RPMB region %d\n", ufs_rpmb->region_id)=
;
 		/* Remove from list first */
 		list_del(&ufs_rpmb->node);
+		rpmb_dev_unregister(ufs_rpmb->rdev);
 		/* Unregister device */
 		device_unregister(&ufs_rpmb->dev);
 	}
diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediate=
k.c
index 5b6bff2cf9a2..caf186966c91 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -541,6 +541,16 @@ static int ufs_mtk_mphy_power_on(struct ufs_hba *hba, =
bool on)
 		if (ufs_mtk_is_va09_supported(hba)) {
 			ufs_mtk_va09_pwr_ctrl(res, 0);
 			ret =3D regulator_disable(host->reg_va09);
+			if (ret) {
+				/*
+				 * The va09 regulator stays enabled, so
+				 * bring the M-PHY back up to keep the
+				 * software state in sync with the
+				 * hardware.
+				 */
+				ufs_mtk_va09_pwr_ctrl(res, 1);
+				phy_power_on(mphy);
+			}
 		}
 	}
 out:
@@ -692,7 +702,7 @@ static void ufs_mtk_init_va09_pwr_ctrl(struct ufs_hba *=
hba)
 {
 	struct ufs_mtk_host *host =3D ufshcd_get_variant(hba);
=20
-	host->reg_va09 =3D regulator_get(hba->dev, "va09");
+	host->reg_va09 =3D devm_regulator_get(hba->dev, "va09");
 	if (IS_ERR(host->reg_va09))
 		dev_info(hba->dev, "failed to get va09");
 	else
@@ -1331,6 +1341,14 @@ static int ufs_mtk_init(struct ufs_hba *hba)
 	return err;
 }
=20
+static void ufs_mtk_exit(struct ufs_hba *hba)
+{
+	struct ufs_mtk_host *host =3D ufshcd_get_variant(hba);
+
+	if (host)
+		ufs_mtk_mphy_power_on(hba, false);
+}
+
 static int ufs_mtk_negotiate_pwr_mode(struct ufs_hba *hba,
 				      const struct ufs_pa_layer_attr *dev_max_params,
 				      struct ufs_pa_layer_attr *dev_req_params)
@@ -2353,6 +2371,7 @@ static void ufs_mtk_config_scsi_dev(struct scsi_devic=
e *sdev)
 static const struct ufs_hba_variant_ops ufs_hba_mtk_vops =3D {
 	.name                =3D "mediatek.ufshci",
 	.init                =3D ufs_mtk_init,
+	.exit                =3D ufs_mtk_exit,
 	.get_ufs_hci_version =3D ufs_mtk_get_ufs_hci_version,
 	.setup_clocks        =3D ufs_mtk_setup_clocks,
 	.hce_enable_notify   =3D ufs_mtk_hce_enable_notify,
diff --git a/drivers/ufs/host/ufshcd-pci.c b/drivers/ufs/host/ufshcd-pci.c
index 668b57403e62..f9abbbc436f4 100644
--- a/drivers/ufs/host/ufshcd-pci.c
+++ b/drivers/ufs/host/ufshcd-pci.c
@@ -644,7 +644,7 @@ static int ufshcd_pci_suspend_prepare(struct device *de=
v)
 {
 	struct ufs_hba *hba =3D dev_get_drvdata(dev);
=20
-	if (!strcmp(hba->vops->name, "intel-pci"))
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci"))
 		return ufs_intel_suspend_prepare(dev);
=20
 	return ufshcd_suspend_prepare(dev);
@@ -654,7 +654,7 @@ static void ufshcd_pci_resume_complete(struct device *d=
ev)
 {
 	struct ufs_hba *hba =3D dev_get_drvdata(dev);
=20
-	if (!strcmp(hba->vops->name, "intel-pci")) {
+	if (hba->vops && !strcmp(hba->vops->name, "intel-pci")) {
 		ufs_intel_resume_complete(dev);
 		return;
 	}
diff --git a/include/linux/rpmb.h b/include/linux/rpmb.h
index ed3f8e431eff..11a5d2646e38 100644
--- a/include/linux/rpmb.h
+++ b/include/linux/rpmb.h
@@ -7,6 +7,7 @@
 #define __RPMB_H__
=20
 #include <linux/device.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
=20
 /**
@@ -48,12 +49,14 @@ struct rpmb_descr {
  * struct rpmb_dev - device which can support RPMB partition
  *
  * @dev              : device
+ * @lock             : serialises requests and protects them against teard=
own
  * @id               : device_id
  * @list_node        : linked list node
  * @descr            : RPMB description
  */
 struct rpmb_dev {
 	struct device dev;
+	struct mutex lock;
 	int id;
 	struct list_head list_node;
 	struct rpmb_descr descr;
diff --git a/include/target/iscsi/iscsi_target_core.h b/include/target/iscs=
i/iscsi_target_core.h
index 51ca80abacf7..5cc688b3f7d1 100644
--- a/include/target/iscsi/iscsi_target_core.h
+++ b/include/target/iscsi/iscsi_target_core.h
@@ -7,6 +7,7 @@
 #include <linux/sched.h>
 #include <linux/socket.h>            /* struct sockaddr_storage */
 #include <linux/types.h>             /* u8 */
+#include <linux/workqueue.h>         /* struct work_struct */
 #include <scsi/iscsi_proto.h>        /* itt_t */
 #include <target/target_core_base.h> /* struct se_cmd */
=20
@@ -682,6 +683,8 @@ struct iscsit_session {
 	struct completion	session_wait_comp;
 	struct completion	session_waiting_on_uc_comp;
 	struct timer_list	time2retain_timer;
+	struct work_struct	time2retain_work;
+	atomic_t		time2retain_fired;
 	struct iscsi_sess_ops	*sess_ops;
 	struct se_session	*se_sess;
 	struct iscsi_portal_group *tpg;
