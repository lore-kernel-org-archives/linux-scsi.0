Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451565;
	b=l0DGJyLDRMRkxKhP3piOjs1zhgeCoMXlsm1UW1hMkEdQ6levHS8c75C90yhEvqX8/G6r
	 Sb3TJs2tggUwz5b2ehXpkMYYTZ18WKFBcPEzY32knfQIPrzehzSa1BWuj/cPwiUVJeyFC
	 apNGyADOpwGhPex0vg2x+U7u0FcEMvleJm85KZAs9nOoh0PdS7zCetUu8ZDWJod4QIe7D
	 U0iIANyH4+r2ECHO9QrKYtPNoEBoFOaFINteAMznEXVaMyETmYc09la/+yXjvPVMM0gTJ
	 wetun+ixYgQRUmB90pxycLLS4btsdKlskMEUkIraBrXvbiEPn4eR8eeIfFdTQb2il8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451565;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JVVdgbBsFVp2A4Pce9IozbLZUq8drKzTLUykB1joefw=;
	b=iLoVXI1bGGmlDL2J0NvIAA6vmZF1Xk1lTDUCulkyY6zTaICxUwpR8dg09bWbBfImKj7r
	 Yn/YtgzkFCw9WMTNMr+HR/J2IypClgM1YEn6UNHAzh3hrb6urlMBL+kM1jlv2PXzwnlry
	 YseHdonN7Bdp6skUeGRzD8hpVPy8lYGIfVs32jecE+y8utHc+MO8VRqkqOt49jXaZCDvH
	 OteHl5Cvd3j/FdwM0Ur8tcOPZbKaiPmT9y1xPy2qqNq5P80X28qLSC0sKF10bGC083k89
	 GrBHdmnpiUkBd5AxmbJ+dM1wf3LhbtzplbdN2ruAPjggAz1DtwBHGTzndd/wLgO7TAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=XL9ymJYN;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D595A606A322;
	Sat,  5 Dec 2026 06:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D595A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=XL9ymJYN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796451561; x=1796710761;
	bh=JVVdgbBsFVp2A4Pce9IozbLZUq8drKzTLUykB1joefw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=XL9ymJYNYMnPDveC24wEcUedLz+vMSIUMTVHm8NViS5CwX6ln7QsXvMTkjg4ojdFL
	 +feS4ga/Gr3bwFLoCV6afq/4eNkG+sFIgfmSgUh7vJdku6woRV0C9b1fY49dX9Y7pr
	 W2QmUg5PiuIYPo5Ez/iwxkk1VHVqQO+kIjtGKnENpUjinHAL9KKth0IDhIBjEGSLzW
	 F4erG+Vy6t5VHb8fcs84G8eAXPmZPzuwTwiS7RYg1IdhWzYYYQlKt7L27aMRDy8sDf
	 GFwKOT+o1IVACI8KSsyAGn4hVjEotDmhaMFCsr3u6qLhepyPVvSMSF1RLGM75Z+wU5
	 qc9jmmTAET4zw==
Date: Sat, 05 Dec 2026 06:19:19 +0000
To: "mkp@kernel.org" <mkp@kernel.org>
From: "Shu Takahashi (Velcore Consulting Inc.)" <kq5y@proton.me>
Cc: "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>, "target-devel@vger.kernel.org" <target-devel@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH] scsi: target: iscsi: Enforce per-ACL authentication on both security stage paths
Message-ID: <20261205061915.36777-1-kq5y@proton.me>
Feedback-ID: 166749768:user:proton
X-Pm-Message-ID: 7c92678752364715cbed9e77250aee7d1981e912
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>

Since the authentication attribute of an ACL was added, a portal group
that does not require authentication can hold ACLs that do.
iscsi_target_handle_csg_zero() refuses an unauthenticated login to such
an ACL on only one of its two paths: a request that goes on to
iscsi_target_do_authentication() is not checked, so the ACL's
requirement is not enforced there.

Do the same check in iscsi_target_do_authentication() before it hands
the request to the authentication code.

OpenAI Codex and Anthropic Claude assisted discovery, analysis, fix
preparation, and validation. The submitter reviewed the code and
results.

On the fixed kernel, unauthenticated logins to CHAP-required ACLs were
refused. Correct one-way and mutual CHAP, deliberately unauthenticated
ACLs, demo mode, and discovery behavior continued to work.

Fixes: a6e0d179764c ("scsi: target: iscsi: Control authentication per ACL")
Cc: stable@vger.kernel.org
Signed-off-by: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>
---
 drivers/target/iscsi/iscsi_target_nego.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target_nego.c b/drivers/target/iscs=
i/iscsi_target_nego.c
index ccd468e..b7b7c85 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -767,6 +767,17 @@ static int iscsi_target_do_authentication(
 =09if (!param)
 =09=09return -1;
=20
+=09/*
+=09 * A request that carries authentication keys comes here without the
+=09 * AuthMethod=3DNone check in iscsi_target_handle_csg_zero().
+=09 */
+=09if (!strncmp(param->value, NONE, 4) && iscsi_conn_auth_required(conn)) =
{
+=09=09pr_err("Initiator sent AuthMethod=3DNone with authentication keys, b=
ut Target is enforcing iSCSI Authentication, login failed.\n");
+=09=09iscsit_tx_login_rsp(conn, ISCSI_STATUS_CLS_INITIATOR_ERR,
+=09=09=09=09    ISCSI_LOGIN_STATUS_AUTH_FAILED);
+=09=09return -1;
+=09}
+
 =09authret =3D iscsi_handle_authentication(
 =09=09=09conn,
 =09=09=09login->req_buf,

base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
--=20
2.56.0


