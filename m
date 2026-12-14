Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224912;
	b=KCTIB16IY8Pr387jmsBnWkQmme/mBQihNDwDvS+e9dIno5p6EtuMQbp8piaM/kr+oOcz
	 uuhq1lCNDmGyjpnPb2Rcn49yG7k1GrX9vq8QW6niKqOt+bjHyoGs+1otwfF6Xei11TWZ8
	 3phTRv0h596t8OCmglBgtJ7Fx7CqwzpCOiezJEygMNALlZY8Qpgz7Do7Ih4PVObPeqnr2
	 ombvQE6cx6p2eILJGTUMWY+oLANBiThogyOngvrBFd7KR/R2cFkJPrtU9JeTDW1jAYigK
	 hl6yz7P5BCQD3K7itnZFMmHnX8Gau8Dfb/BtBZLW6LIyGWvSMBNIWq5wrAGpFt849kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224912;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fiuTTedChgFfRA4Wnn16X2S75z5TxwWE3N6iyCcHSkk=;
	b=TK17tenAkw7IEo2r4MrI5AEjFqbMp9JesR2QioiPD1e5RbMqk9EX4K1lTHWUOzeNuidW
	 JlXd5+nzHB92AS515UK7IwEwtacFxiSsGjAP2lEPwPOE1/THcWGjt9i3o4fxyCfcXVh4E
	 NZj6SR+ZAY1h6BOG4zaWGwO1EPIw2cfJ49qqU8mFYAuJKo5kIQBoX5o2xhoU1X2Q0TXd2
	 p3wwuapXwLqxoXiYRo4u6sBEXv/7Bm3L2JZARLZCg9lYYo6Yb1z/RceKVfd/zLeN2fuVs
	 9E3ILRrErEj6mPiz1Eju/e/+wV0/JqcF+Y0nOPzKei/UHjqa8rXrdwWP3r4IpIejaPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5Cd0XEE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB65606A31D;
	Mon, 14 Dec 2026 05:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5Cd0XEE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224912;
	b=ft6M8lDkIZid6t+8k9n1Kg8RL2P2rzXEv33Mj/ck3qDUdOrePCBlz3D26o174jjrl6C1
	 TZM79O50wIe3hE/66U4jOvqXmXNYfkwvQgoKe4SadM1sF9c0ihOJqRavk2pVzvpvfaV7j
	 HL1QVMsk68Dcu/iNxa/sQ548Az4E4h33jLdN5s2g6lnmU14GaElslvJ1m7Pmymlm3JGmw
	 yi0lVp1FNggIOaeTq5nNefc2yR3igODZUM7C1e2qDRkUIJnMV1OCIZ5PKndr/uGm0vhv3
	 Cs00u2yc+4+YcwVeXKoXgNWnhMZoagwd52bm/+SXkc9UE/4b9KSOpuHNL16ac+2AyBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224912;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fiuTTedChgFfRA4Wnn16X2S75z5TxwWE3N6iyCcHSkk=;
	b=Iej0mV3qy0qavs3Lnpa8usTWEu3dZjkWZWR8VDi8kxgv78T/XgccuqLYc2dPtJnqrMSD
	 YzQ5tNAg6zGiDs5DLKu0kOFSm56t+P3MPsF2iG+JurWzx1lIig8M98tr+M6SSHh5GOBMu
	 4ponZxZ52W8aIlwHLQz6V5T8Odd+qa+vwybq8H5tdY96amswRo5SfWEKaydeP89gKb0Aj
	 cXgsGIY5qJdvepC6/ffy2dbK3AqcEQEktIN7JxF+h12vQBVNwibcW/YeLCfy4PnIaWfzJ
	 3LR7KrViCZkeDI5zseZkJepsa13uMXI4iBi0C+88K8Ymn74zVFU/THGFso6kOXrM9bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C05771F01563;
	Mon, 14 Dec 2026 05:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224912;
	bh=fiuTTedChgFfRA4Wnn16X2S75z5TxwWE3N6iyCcHSkk=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=M5Cd0XEEBh/HEB2BlMLgqjoFFakxdLsIom+kj+NyaTznawtI0FsxWn44ZrfkXU44X
	 hgryGhXsd4rdBGySxpWP7R+LMCqFZhGztsp8DBRRjytbp5HKriZBhIyI9go+cUiIGv
	 FfgJ4VG0xWjmEY3CItxXbPgQDa4hJPyUGegK6tTR31M6Bsiob7AYo77n40tnE9kiA4
	 YyAs0dnCwEGTE3VTCAbGeQeOu4iuukQ/hwzTJNPfOEJ+GKR9Fev2qwqjKKSjDZe0dl
	 kYWbs/GOzAdvTw79UIzz75yaTL3Rsm/H9Dp3eqTrl+YzjcgdfpK5TmmwdTh/XO9Jnq
	 wUfiQf8n+JvIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 381F453942;
	Mon, 14 Dec 2026 05:08:31 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: fix use-after-free when disabling dev
 entries
Date: Mon, 14 Dec 2026 13:08:30 +0800
Message-ID: <20261214050830.386-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224910; l=3900;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=JRDi0hVTNIqFMQb5ROXavtIp8lr/hpwzZFXUlxtJBT8=;
 b=/ZDANPkkQbo2g6FhBwf4orDf1vnmm+QusiPiIyDzS+EvK5tTKivkPL/id5ySqHM65yN6JffdS
 WGwLr3eBEuaDmESfUrGjZVULcpcFl2vOAdGDpZ4eI/oMJeoL1Td05kR
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Both core_free_device_list_for_node() and core_clear_lun_from_tpg() hold
nacl->lun_entry_mutex without rcu_read_lock() and walk
nacl->lun_entry_hlist with hlist_for_each_entry_rcu(). Inside the loop
body, core_disable_device_list_for_node() unlinks the entry with
hlist_del_rcu(), waits for PR references, schedules
call_rcu(&orig->rcu_head, target_free_dev_entry) to kfree() the entry,
and then calls core_scsi3_free_pr_reg_from_nacl() and
target_luns_data_has_changed().

Because no RCU read-side critical section is held across the outer loop,
an RCU grace period can elapse and target_free_dev_entry() can free deve
before core_disable_device_list_for_node() returns. Advancing the loop
cursor via hlist_next_rcu(&deve->link) then reads freed memory, causing
a KASAN slab-use-after-free:

  BUG: KASAN: slab-use-after-free in core_clear_lun_from_tpg+0x166/0x190
  Read of size 8 at addr ffff88800f2db510 by task test_target_tea/114
  Call Trace:
   core_clear_lun_from_tpg+0x166/0x190
   core_tpg_remove_lun+0x74/0x420
   target_fabric_port_unlink+0xee/0x1a0
   configfs_unlink+0x30d/0x6d0

  Freed by task 114:
   kfree+0x303/0x530
   rcu_core+0x68c/0x1de0

  Last potentially related work creation:
   __call_rcu_common.constprop.0+0x7b/0x270
   core_disable_device_list_for_node+0x2c6/0x3c0
   core_clear_lun_from_tpg+0x10c/0x190

Since all mutations to nacl->lun_entry_hlist are serialized by
nacl->lun_entry_mutex, use hlist_for_each_entry_safe() in both
core_free_device_list_for_node() and core_clear_lun_from_tpg() so the
next pointer is saved before calling core_disable_device_list_for_node().

Also pass lockdep_is_held(&nacl->lun_entry_mutex) to
hlist_for_each_entry_rcu() in target_nacl_find_deve(), which is called
under either rcu_read_lock() or nacl->lun_entry_mutex, and update its
stale comment accordingly.

Fixes: 29a05deebf6c ("target: Convert se_node_acl->device_list[] to RCU hlist")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/target/target_core_device.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a91fee..7278f4c89a98 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -235,9 +235,10 @@ void core_free_device_list_for_node(
 	struct se_portal_group *tpg)
 {
 	struct se_dev_entry *deve;
+	struct hlist_node *tmp;
 
 	mutex_lock(&nacl->lun_entry_mutex);
-	hlist_for_each_entry_rcu(deve, &nacl->lun_entry_hlist, link)
+	hlist_for_each_entry_safe(deve, tmp, &nacl->lun_entry_hlist, link)
 		core_disable_device_list_for_node(deve->se_lun, deve, nacl, tpg);
 	mutex_unlock(&nacl->lun_entry_mutex);
 }
@@ -257,13 +258,14 @@ void core_update_device_list_access(
 }
 
 /*
- * Called with rcu_read_lock or nacl->device_list_lock held.
+ * Called with rcu_read_lock or nacl->lun_entry_mutex held.
  */
 struct se_dev_entry *target_nacl_find_deve(struct se_node_acl *nacl, u64 mapped_lun)
 {
 	struct se_dev_entry *deve;
 
-	hlist_for_each_entry_rcu(deve, &nacl->lun_entry_hlist, link)
+	hlist_for_each_entry_rcu(deve, &nacl->lun_entry_hlist, link,
+				 lockdep_is_held(&nacl->lun_entry_mutex))
 		if (deve->mapped_lun == mapped_lun)
 			return deve;
 
@@ -490,12 +492,13 @@ void core_clear_lun_from_tpg(struct se_lun *lun, struct se_portal_group *tpg)
 {
 	struct se_node_acl *nacl;
 	struct se_dev_entry *deve;
+	struct hlist_node *tmp;
 
 	mutex_lock(&tpg->acl_node_mutex);
 	list_for_each_entry(nacl, &tpg->acl_node_list, acl_list) {
 
 		mutex_lock(&nacl->lun_entry_mutex);
-		hlist_for_each_entry_rcu(deve, &nacl->lun_entry_hlist, link) {
+		hlist_for_each_entry_safe(deve, tmp, &nacl->lun_entry_hlist, link) {
 			if (lun != deve->se_lun)
 				continue;
 
-- 
2.43.0



