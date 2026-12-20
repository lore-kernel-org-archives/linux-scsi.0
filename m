Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789385;
	b=MNAkXLJDMYYnBrvuh4ZkUPzm15t6c6qHf4tasNItBHO0wXxdaxNJJ3g8OBKPeXgjKV/B
	 Ycow7LDxzG38XPk07aJFrikxnBws6VJten0HQePhkrL/jAEbR30jDYeSDQPjAyffU2fAb
	 tt4aADKnw1QIQBpclvUcToUPph76qU/TGQPBtudyFHRYFjuh7+cYHpAFO3W0dU2K9mTAl
	 S1Wi9xaA9F776YePVtXah3XlX9lcgeXqZH8o6JCBmqEZl3s0n9DycMFfrT85sGgjgzqj+
	 7fanUkBbXjWwZ0NAnJbo7cZgljvvMrQ8Wk4SHllEbLKzQBIl1Hx1ChAzCxnaF/Vp+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0gUr9m+O4XLe1CQrBfp38gPEqbMUb8aXMnhaWC1QahE=;
	b=O+JRL0H2JMKkPvFcmShY0QjuYXLTf6LFCEiW3H51l14yNX1OUa0127J9RgQO6MY79VxM
	 7P/nFZcaEOJRPPmL3U8+d+ztg4i4Ym5xyxa1/x1f5GQSW2nfq0yFFAvFFs9Gbbl92uTW+
	 5VmvYEj14Y1jiNMDev8DkZAO33A5iqJPbij9asEVvBFRvyjzTiHN+3101oPPsTEP69VGm
	 Kr4gQ29eTTt3vqWTmhAPEzLwJApU4qNMQadMe9szfjT7qQNR8SyPcgFCU2xpq7c9Eghmx
	 g+KCktIgLc6B4WjAI2sz5lVW1cJAVpjtH92S8sncr2iLNxDstQzKJDYgjsKYrPoPWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaNsc3Ze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BCE606A31A
	for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 17:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaNsc3Ze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253BA1F000D9;
	Sun, 20 Dec 2026 17:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789385;
	bh=0gUr9m+O4XLe1CQrBfp38gPEqbMUb8aXMnhaWC1QahE=;
	h=From:To:Cc:Subject:Date;
	b=IaNsc3ZeOjIlQFVEniFajPJIOrfod1hjaBccSM+/M8z/cg85nkeCh4mZnj+rWZSwG
	 QLNSVpc99WR39EzAmOh6tZZMUmOZ45+IpiyDkn8C48SG8CKeAw17NZ4r8AAAsmdsuq
	 iTrT9sIUdp/kHL60CCbFeAH6SiFgJhQIo35vv0niDYCgvzoKpZX/ofxfJleY/jOQIb
	 sQIyr+i1Vkr3F351fL8+VRx6+c3+gRyZheNATSY5Nax0W0zgEjt9BdYnNQ/ZevDF1Z
	 MfHbcjGUdGmDlpx6GfihxTeFy6xXQlLJ+hDdlErOrdcy6RLc/z9rtX1v5uxiGXXsc7
	 gA/HUi236kmdQ==
From: Sasha Levin <sashal@kernel.org>
To: Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: mptfusion: Fix sas_topology_mutex recursion in expander removal
Date: Sun, 20 Dec 2026 12:56:23 -0500
Message-ID: <20261220175623.3714201-1-sashal@kernel.org>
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

When an IOC reset (from SCSI error handling, the fault watchdog or an
mptctl reset) runs after a chain of cascaded SAS expanders has gone away
and before their removal events were handled, the firmware event worker
can hang forever, and all later hotplug events are then dropped. With
older firmware, where the driver queues the same topology rescan when a
discovery completes, unplugging the first of two daisy-chained enclosures
can hang the worker. Once it hangs, SCSI scans and sysfs reads that need
the topology mutex block, and the next IOC reset of that controller hangs
waiting for the rescan.

mptsas_not_responding_devices() holds sas_topology_mutex while it deletes
the vanished parent expander, and mptsas_delete_expander_siblings() looks
up the expander behind it with mptsas_find_portinfo_by_sas_address(),
which takes sas_topology_mutex again.

Split the lookup into a helper for mutex holders and a locking wrapper,
and tell mptsas_expander_delete() whether its caller holds the mutex.

Found with slockdep.

Fixes: eedf92b99806 ("[SCSI] mpt fusion: Rescan SAS topology added")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on mkp/scsi.git 7.5/scsi-staging (e9eeb9739955), not on any other patch of mine.
It also applies unchanged to 7.4/scsi-fixes, mainline and linux-next.

 drivers/message/fusion/mptsas.c | 41 ++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/drivers/message/fusion/mptsas.c b/drivers/message/fusion/mptsas.c
index c362f09a8c555..b9639d17437ee 100644
--- a/drivers/message/fusion/mptsas.c
+++ b/drivers/message/fusion/mptsas.c
@@ -125,7 +125,7 @@ static void mptsas_send_link_status_event(struct fw_event_work *fw_event);
 static struct mptsas_portinfo	*mptsas_find_portinfo_by_sas_address
 		(MPT_ADAPTER *ioc, u64 sas_address);
 static void mptsas_expander_delete(MPT_ADAPTER *ioc,
-		struct mptsas_portinfo *port_info, u8 force);
+		struct mptsas_portinfo *port_info, u8 force, bool locked);
 static void mptsas_send_expander_event(struct fw_event_work *fw_event);
 static void mptsas_not_responding_devices(MPT_ADAPTER *ioc);
 static void mptsas_scan_sas_topology(MPT_ADAPTER *ioc);
@@ -420,7 +420,7 @@ mptsas_find_portinfo_by_handle(MPT_ADAPTER *ioc, u16 handle)
 }
 
 /**
- *	mptsas_find_portinfo_by_sas_address - find and return portinfo for
+ *	__mptsas_find_portinfo_by_sas_address - find and return portinfo for
  *		this sas_address
  *	@ioc: Pointer to MPT_ADAPTER structure
  *	@sas_address: expander sas address
@@ -430,7 +430,7 @@ mptsas_find_portinfo_by_handle(MPT_ADAPTER *ioc, u16 handle)
  *	Return: %NULL if not found.
  **/
 static struct mptsas_portinfo *
-mptsas_find_portinfo_by_sas_address(MPT_ADAPTER *ioc, u64 sas_address)
+__mptsas_find_portinfo_by_sas_address(MPT_ADAPTER *ioc, u64 sas_address)
 {
 	struct mptsas_portinfo *port_info, *rc = NULL;
 	int i;
@@ -440,7 +440,6 @@ mptsas_find_portinfo_by_sas_address(MPT_ADAPTER *ioc, u64 sas_address)
 	    ioc->hba_port_num_phy))
 		return ioc->hba_port_info;
 
-	mutex_lock(&ioc->sas_topology_mutex);
 	list_for_each_entry(port_info, &ioc->sas_topology, list)
 		for (i = 0; i < port_info->num_phys; i++)
 			if (port_info->phy_info[i].identify.sas_address ==
@@ -449,10 +448,20 @@ mptsas_find_portinfo_by_sas_address(MPT_ADAPTER *ioc, u64 sas_address)
 				goto out;
 			}
  out:
-	mutex_unlock(&ioc->sas_topology_mutex);
 	return rc;
 }
 
+static struct mptsas_portinfo *
+mptsas_find_portinfo_by_sas_address(MPT_ADAPTER *ioc, u64 sas_address)
+{
+	struct mptsas_portinfo *port_info;
+
+	mutex_lock(&ioc->sas_topology_mutex);
+	port_info = __mptsas_find_portinfo_by_sas_address(ioc, sas_address);
+	mutex_unlock(&ioc->sas_topology_mutex);
+	return port_info;
+}
+
 /*
  * Returns true if there is a scsi end device
  */
@@ -3477,10 +3486,11 @@ mptsas_expander_event_add(MPT_ADAPTER *ioc,
  * @ioc: Pointer to MPT_ADAPTER structure
  * @parent: the parent port_info object
  * @expander: the expander port_info object
+ * @locked: the caller holds the sas_topology_mutex
  **/
 static void
 mptsas_delete_expander_siblings(MPT_ADAPTER *ioc, struct mptsas_portinfo
-    *parent, struct mptsas_portinfo *expander)
+    *parent, struct mptsas_portinfo *expander, bool locked)
 {
 	struct mptsas_phyinfo *phy_info;
 	struct mptsas_portinfo *port_info;
@@ -3505,8 +3515,12 @@ mptsas_delete_expander_siblings(MPT_ADAPTER *ioc, struct mptsas_portinfo
 		    MPI_SAS_DEVICE_INFO_EDGE_EXPANDER ||
 		    rphy->identify.device_type ==
 		    MPI_SAS_DEVICE_INFO_FANOUT_EXPANDER) {
-			port_info = mptsas_find_portinfo_by_sas_address(ioc,
-			    rphy->identify.sas_address);
+			if (locked)
+				port_info = __mptsas_find_portinfo_by_sas_address(ioc,
+				    rphy->identify.sas_address);
+			else
+				port_info = mptsas_find_portinfo_by_sas_address(ioc,
+				    rphy->identify.sas_address);
 			if (!port_info)
 				continue;
 			if (port_info == parent) /* backlink rphy */
@@ -3515,7 +3529,7 @@ mptsas_delete_expander_siblings(MPT_ADAPTER *ioc, struct mptsas_portinfo
 			Delete this expander even if the expdevpage is exists
 			because the parent expander is already deleted
 			*/
-			mptsas_expander_delete(ioc, port_info, 1);
+			mptsas_expander_delete(ioc, port_info, 1, locked);
 		}
 	}
 }
@@ -3526,11 +3540,12 @@ mptsas_delete_expander_siblings(MPT_ADAPTER *ioc, struct mptsas_portinfo
  *	@ioc: Pointer to MPT_ADAPTER structure
  *	@port_info: expander port_info struct
  *	@force: Flag to forcefully delete the expander
+ *	@locked: the caller holds the sas_topology_mutex
  *
  **/
 
 static void mptsas_expander_delete(MPT_ADAPTER *ioc,
-		struct mptsas_portinfo *port_info, u8 force)
+		struct mptsas_portinfo *port_info, u8 force, bool locked)
 {
 
 	struct mptsas_portinfo *parent;
@@ -3565,7 +3580,7 @@ static void mptsas_expander_delete(MPT_ADAPTER *ioc,
 	    port_info->phy_info[0].identify.sas_address;
 	parent = mptsas_find_portinfo_by_handle(ioc,
 	    port_info->phy_info[0].identify.handle_parent);
-	mptsas_delete_expander_siblings(ioc, parent, port_info);
+	mptsas_delete_expander_siblings(ioc, parent, port_info, locked);
 	if (!parent)
 		goto out;
 
@@ -3653,7 +3668,7 @@ mptsas_send_expander_event(struct fw_event_work *fw_event)
 			mptsas_expander_event_add(ioc, expander_data);
 	} else if (expander_data->ReasonCode ==
 	    MPI_EVENT_SAS_EXP_RC_NOT_RESPONDING)
-		mptsas_expander_delete(ioc, port_info, 0);
+		mptsas_expander_delete(ioc, port_info, 0, false);
 
 	mptsas_free_fw_event(ioc, fw_event);
 }
@@ -3904,7 +3919,7 @@ mptsas_not_responding_devices(MPT_ADAPTER *ioc)
 		}
 
 		if (!found_expander) {
-			mptsas_expander_delete(ioc, port_info, 0);
+			mptsas_expander_delete(ioc, port_info, 0, true);
 			goto redo_expander_scan;
 		}
 	}
-- 
2.53.0

