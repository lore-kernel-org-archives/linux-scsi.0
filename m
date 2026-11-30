Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044899;
	b=oXAPzOzTxsS0fXwREXJFcvHmjvgw2bOS90uvRb9/jBGrS6ki6HXEknA00ADmfWaTEWsn
	 HUmz+jRQqTcerIsQUz+14uTbPrdQDNl/5sIPQkdbQP+jGr9nmyIGyVJ7RD30lQLu7FizN
	 q4vami7l2Y5ULhdmuOh8xFiBmqAgTv3TUBBsXiHw9cfVGY3fLqmeCrYzDyMUNSFXAWtl1
	 tYcgiL8VmhRZ3C6z/x9UvGGonC681CPtcmxemzLWUo5J0CH2KM97Mrv/CRfc41WQwAl7T
	 p1DKi3fZmEEF9V+khFBONMrjRgmAMxIhbTGCCKvPkHpGtCAuYO8Qg3HIHOmlglkT9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044899;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KgpY4MbXUKMwHSuB9USz7IvDVIapYkfjiQ3JThKAESs=;
	b=INvX+Elaex7nFr1GbvwfgRFdG6GGvBCmMsnT+NEwRul6KrpVrFgHVh+zEHkkYvY1X9Xy
	 UeBCDmumdRDL+wnL4dnjNga2BzTNdyKx9SUSgiSSvh5BbX2bxoA0HhCdntsJsmHsCJUkx
	 Li2EcKGtx9s0VUrWKfaCahqj5CXFOMFnJIg/2wjF2drS15O4ioVl10f76Lwt7wKKE9huk
	 CXabAgLtiauzwdHVs+FToJ9ufutG+QVE8LboR0T578+hOEKM5DZ9jo7RKpz0UqTh18d6A
	 2Jp/oM94yqAxjUBQGpYOOlrF7Q9GbocB5sfIEUc/ZuVmlYYCqSqMbS5/wtiQ2x7d/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgP3n2QX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685E2606A69F;
	Mon, 30 Nov 2026 13:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgP3n2QX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AA741F00934;
	Mon, 30 Nov 2026 13:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044898;
	bh=KgpY4MbXUKMwHSuB9USz7IvDVIapYkfjiQ3JThKAESs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AgP3n2QXcaRnH+SZZPTcNUUtYu0eaHkkgzpy1aEYxRypsDrAGfeOTD08lhUAvdm6J
	 TAWP9RsBfQw19K0kog4c88BQfMz2Z1uQ07947QZJA5HhFVUuQFqx5pAlIrrXyCG/wn
	 3v6J67/4plif1Bd+RtneQEJvaycTH/uzhEdMq7ofWPlsvHQuH6D/hBSQi5ArTVzW8q
	 eT82c0If9x49vnDKIYZNgBzR5Mo4FKO2YEoMmHH8Y+HbD0aKH/G9M94TQWkxbPLGaF
	 qpFSgiH6XP5MUq/Ty+KxS3hoKpz6Cmx5IGGPJIV53cRkM0T4kC4frH5edIQtaUWh/N
	 R6cRLad0aEKkA==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 30 Nov 2026 08:21:04 -0500
Subject: [PATCH v5 02/12] scsi: mpt3sas: Disarm a requeued event's timer
 when it leaves the event list
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-sas-abba-v5-2-487c39d1114f@kernel.org>
References: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
In-Reply-To: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
To: Sathya Prakash <sathya.prakash@broadcom.com>, 
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>, 
 Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>, 
 Ranjan Kumar <ranjan.kumar@broadcom.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>, 
 James Bottomley <JBottomley@Parallels.com>
Cc: Keith Busch <kbusch@kernel.org>, 
 Sreekanth Reddy <Sreekanth.Reddy@lsi.com>, MPT-FusionLinux.pdl@broadcom.com, 
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4568; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=AVTuoptfkxRh0iYgkR43g7WK3y9t9gebKpbS6A/gLns=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrDXhbPTM9HU/K7GqehPHl/HrKZJeT7EZ2j/ONw
 HkTMZ3+xGGJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaw14WwAKCRAADmhBGVaC
 FTPjD/9IAkYPr/31iru9Cm43ucUgcBtzLC9t6XH4lmeTH3pwV6y6AD39k1S2gF3rXYTkdEIAL/q
 2Ss7h/k6pWxaT1LeC2yqwuRb6/6RZXIMAYuTHo4aNUVVMP4OBd2Ls3RXyvH5ikqLYHKlkNylXoH
 1KDKchLf7Wkl3TR74yovy5pBh6A2EopmFXza/i/tGkhNgydE9vz24VhgFjaeSxLuMZVxcE+eIH+
 5VFXJ1Rm5Df1HfFJJA8XLsLNCZP08Q9Nb6OFZBhSO4AaDKFFAp8CHXw0y4sOp16Y8X3LjRRQBDN
 YHzvpQ5fkBAfDlBnSxyi0Vg2eYBGJ0lhFupqaCNRyASw+IbXT+FN9KBTR1ZlZBrsOh2cYyJvdy+
 d0BCSzDhgdFupM3YJGH6httWVz/62Yn08xsXvrqBpx0/Zu5oTI1Tu5Ogx/VvAsp0wWePNu07gso
 w3Qhj/CFYnPmDgD9V9U5AxckvpRWFL32NfyKynK2lfnhniIvhejs6/nRnypwZOybkyYEO6l7BgN
 SP/GywvPIPDanvz94eqJn9+dketPIslfp+DAhoM8Hj8dKjJ56tB7i/s++Tz1cukj9AWEXDFyIe+
 8snC1lvQEn3OENdZp6OlNt9itDV94gB4QnsEz6kx5TcZEYNc4kxAA/tz6MC4tFu24oRs70KtEVY
 zSLD8w0eCzfhuMA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

_scsih_fw_event_cleanup_queue() takes an event off fw_event_list in
dequeue_next_fw_event(), under fw_event_lock. It cancels the timer of a
requeued event later, outside the lock. Between these two steps, the
event is not on the list but its timer is still armed.

Nothing serializes scsih_remove() or scsih_shutdown() with a host reset.
Thus a reset cleanup can overlap with the cleanup in teardown, for
example when the driver is unbound during a SCSI EH host reset:

  CPU0 (reset cleanup)                CPU1 (scsih_remove)
  dequeue_next_fw_event()
    takes E off the list
                                      _scsih_fw_event_cleanup_queue()
                                        list is empty, returns
                                      destroy_workqueue(wq)
  E's timer fires
    __queue_work() on the freed wq
  cancel_delayed_work_sync()

Cancel the timer with cancel_delayed_work() in dequeue_next_fw_event(),
under fw_event_lock, together with list_del_init(). The timer path does
not take fw_event_lock, and the driver already queues work under it.
Thus a cleanup that finds the list empty knows that no requeued event
has an armed timer. Keep cancel_delayed_work_sync() for an instance
that is already running, and put the reference of the work if either
cancel took the pending work.

Sashiko found this race in a review of the previous patch.

Fixes: ad5957193107 ("scsi: mpt3sas: Add firmware event requeue support for busy devices")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index 545913123d01..f97606785eac 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -3800,16 +3800,32 @@ mpt3sas_port_enable_complete(struct MPT3SAS_ADAPTER *ioc)
 	fw_event_work_put(fw_event);
 }
 
-static struct fw_event_work *dequeue_next_fw_event(struct MPT3SAS_ADAPTER *ioc)
+/*
+ * Take the next event off fw_event_list.  *@disarmed is set if this
+ * cancelled the pending delayed_work of a requeued event, and the caller
+ * then puts the reference that the work held.
+ */
+static struct fw_event_work *dequeue_next_fw_event(struct MPT3SAS_ADAPTER *ioc,
+						   bool *disarmed)
 {
 	unsigned long flags;
 	struct fw_event_work *fw_event = NULL;
 
+	*disarmed = false;
 	spin_lock_irqsave(&ioc->fw_event_lock, flags);
 	if (!list_empty(&ioc->fw_event_list)) {
 		fw_event = list_first_entry(&ioc->fw_event_list,
 				struct fw_event_work, list);
 		list_del_init(&fw_event->list);
+		/*
+		 * Disarm the timer of a requeued event in the same step that
+		 * takes the event off the list.  An overlapping cleanup that
+		 * finds the list empty, such as the one in scsih_remove(),
+		 * can then destroy the workqueue.  The timer must not fire
+		 * after that.
+		 */
+		if (fw_event->delayed_work_active)
+			*disarmed = cancel_delayed_work(&fw_event->delayed_work);
 		fw_event_work_put(fw_event);
 	}
 	spin_unlock_irqrestore(&ioc->fw_event_lock, flags);
@@ -3830,6 +3846,7 @@ static void
 _scsih_fw_event_cleanup_queue(struct MPT3SAS_ADAPTER *ioc)
 {
 	struct fw_event_work *fw_event;
+	bool disarmed;
 
 	if ((list_empty(&ioc->fw_event_list) && !ioc->current_event) ||
 	    !ioc->firmware_event_thread)
@@ -3844,7 +3861,7 @@ _scsih_fw_event_cleanup_queue(struct MPT3SAS_ADAPTER *ioc)
 		ioc->current_event->ignore = 1;
 
 	ioc->fw_events_cleanup = 1;
-	while ((fw_event = dequeue_next_fw_event(ioc)) ||
+	while ((fw_event = dequeue_next_fw_event(ioc, &disarmed)) ||
 	     (fw_event = ioc->current_event)) {
 
 		/*
@@ -3891,10 +3908,13 @@ _scsih_fw_event_cleanup_queue(struct MPT3SAS_ADAPTER *ioc)
 		 *
 		 * An event requeued by _scsih_fw_event_requeue() is pending
 		 * on its delayed_work instead, and its timer must not fire
-		 * after the workqueue is destroyed.
+		 * after the workqueue is destroyed.  dequeue_next_fw_event()
+		 * already disarmed a pending timer.  If either cancel took
+		 * the pending work, put the reference that the work held.
 		 */
 		if (fw_event->delayed_work_active) {
-			if (cancel_delayed_work_sync(&fw_event->delayed_work))
+			if (cancel_delayed_work_sync(&fw_event->delayed_work) ||
+			    disarmed)
 				fw_event_work_put(fw_event);
 		} else if (cancel_work_sync(&fw_event->work)) {
 			fw_event_work_put(fw_event);

-- 
2.56.1

