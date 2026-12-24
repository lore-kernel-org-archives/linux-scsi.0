Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076898;
	b=njev9a0Nwe9GthFu3/+zTRdS1DQ+YVEIdnnolOCwRXUPwDVOY75sV6cbYYgwVwFhqHHx
	 LR3lvok1XE75kfYDrdF6+Mm8YpogEFv4XkowWd2FyY9o2Ac2MolM5uvRI+5p+VMbCEgkX
	 O2EIFcCJxcKPIGWSlgKd743EkagisMvavGZ9du3ELipNvn+363cd1ZeWqXPEher+Z5Fg/
	 /CrG6SKjSJvujrdnPcAFNDCphITq2GxzWnUu5fuRJiMgTvVQa19rZuEqwAYzdvhTopYzc
	 sSQSQ9VsQqfBlaufnMMjfWMECXbe58RMUJdcGJ0WayCGNOndb/26ZppvTErZ7wd9k7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3xRprQ32SHWLjg4wYe3pjeNYDEN3kKDBggTYch+opg8=;
	b=jvCtavhAcAA7ptPhcJxkLDs/QEssyhZrB5RJzwwWWpCpZUjMF+qbgvM4z5ktcbmYR/Im
	 l6dUBENHxx7rcG7857oIRWOM4+mHQwGwTm4p94jJXt/ohuCsAkBrLzTtVEDxqpxtI/XqW
	 rc1uidiglTzt7SJy8hCoTXHuqSTonXg0MHUpDa/gWHt8qegXdqeherUtfHElZ/aAUPhSL
	 okj/DIq+cxchhp+i18Loq5MEyxAcFyzOYVLWA/Tq9ss5tHaUivbIfMQMbkKhaRfBtRM2z
	 U0UPyerWepnmQspdLJ7sItLbOSBSnhgmoLCag3XiJaQ0IbbQuNZqnw+qAiiK/fWdV2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDH2SCVC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F01B606A31A;
	Thu, 24 Dec 2026 01:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDH2SCVC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271961F000D9;
	Thu, 24 Dec 2026 01:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076898;
	bh=3xRprQ32SHWLjg4wYe3pjeNYDEN3kKDBggTYch+opg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mDH2SCVCNk1nZR8bkeGZ16kt7h/T+mH/TI9GGiZtyRCBex1FZWTtazQd+GmDsDMBq
	 pOGqT2/qy7UlRoIEiX22uSF71eqdJSphnaiSdmSFLHbx4KZIerzjIfO5AdM43sEaoE
	 sgkQzUTHFkJsbWxB5DE588KO+/z9XXWcsZaW21SW+IIvPHpklLcz/D4ZEZ/K93bZRX
	 1kajuJ/W+xa81+bZs9XvN1sAjKqFqk8vcqJsPampbSmNQXIg3hevLEBkm9way7EKj+
	 KW6OXip4go9Vr/AnGcOSYmqMRNvo2JwQFVZYuZFj5ylu71TR7OG/YOQKLeP0ArhLVK
	 liDPaH7cTTuHA==
Message-ID: <sashiko-outbox-286738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] scsi: target: iscsi: don't expire a session that
 a login is joining
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Wade" <danjwade95@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <b926f822dfa5d6761820d36c9b7e9370e468c9c2.1798073391.git.danjwade95@gmail.com>
References: <cover.1798073391.git.danjwade95@gmail.com>
 <b926f822dfa5d6761820d36c9b7e9370e468c9c2.1798073391.git.danjwade95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:48:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iscsi-target: session leak in iscsi_post_login_handler() usage
  count order
--

commit f6b354643f975eb02ab6845ffb43cda07888641d
Author: Daniel Wade <danjwade95@gmail.com>

scsi: target: iscsi: don't expire a session that a login is joining

This commit skips session expiration in iscsit_time2retain_work() while
session_usage_count is non-zero, restarts the timer and drops the usage cou=
nt
under the same session_lock on login failure, and stops the old timer earli=
er
in iscsi_post_login_handler().

> diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/i=
scsi/iscsi_target_login.c
> index 77d4d0e572dd1..52cb29d30eca2 100644
> --- a/drivers/target/iscsi/iscsi_target_login.c
> +++ b/drivers/target/iscsi/iscsi_target_login.c
[ ... ]
> @@ -724,12 +734,6 @@ void iscsi_post_login_handler(
>  		 */
>  		complete(&conn->rx_login_comp);
>  		iscsit_dec_conn_usage_count(conn);
> -
> -		if (stop_timer) {
> -			spin_lock_bh(&se_tpg->session_lock);
> -			iscsit_stop_time2retain_timer(sess);
> -			spin_unlock_bh(&se_tpg->session_lock);
> -		}
>  		iscsit_dec_session_usage_count(sess);
>  		return;
>  	}

[Severity: High]
Can this still leak the iSCSI session if the new connection closes before
iscsit_dec_session_usage_count() runs?

Once complete(&conn->rx_login_comp) and iscsit_dec_conn_usage_count(conn)
run on a non-leading login, an initiator that negotiated DefaultTime2Retain=
=3D0
can immediately log out the sole connection.  The new Time2Retain timer can
then fire before the login thread drops its session usage count:

CPU0 (login)                      CPU1 (conn close / kworker)
iscsi_post_login_handler()
  complete(&conn->rx_login_comp)
  iscsit_dec_conn_usage_count()
                                  iscsit_close_connection()
                                    sess->session_state =3D
                                      TARG_SESS_STATE_FAILED
                                    iscsit_start_time2retain_handler()
                                  iscsit_time2retain_work()
                                    sees session_usage_count =3D=3D 1
                                    clears ISCSI_TF_RUNNING
                                    returns  <-- timer dropped
  iscsit_dec_session_usage_count()
  return                          <-- session leaked

Because iscsit_time2retain_work() assumes the usage count holder will either
stop or restart the timer, the session is left stuck in TARG_SESS_STATE_FAI=
LED
with no timer armed, leaking the session and hanging ACL or TPG removal.

Moving iscsit_dec_session_usage_count(sess) before
complete(&conn->rx_login_comp) and iscsit_dec_conn_usage_count(conn) would
drop the session usage count while the connection is still pinned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798073391.gi=
t.danjwade95@gmail.com?part=3D2
