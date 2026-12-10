Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900810;
	b=jP56aWWrWfg7qe5O71rCeLVP/Gq1Ly69tt+rSMuy4fxvYRKwYeiB654kZxyPJoIx5cJj
	 EAMvDqPz3aQi0dTPB2RQFs3Q8QkzzLgi8FvNPSVGowX2Kcaie044AF4p2uopDXoCGnbsR
	 FC0dIYsZL/F4OdXEk64Pdt+rmGNulFEOSA8c1rhIbsFwNEjSsPoMME6L3WOgkwNb8N5c6
	 a3exjVROe0erA6qwjGH22NGpqR6WJ6N19BD7QKQJJLF/zrKLdFKpY5ERhIQKBRd9XUnol
	 SKsBEXzOMJqycR20sNZA7BCs78FFnmEjI5Tw+ZgEuf+EX6a9LNv5jnkznma+gJ6OPGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900810;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gslX8uo8bmDEVHGJhH797mnlU1SfJPxIJFPw2w3H85c=;
	b=X1JA9jW+yaJid8N9Kz5nGF7ZUF2pT8As6ARP0McOcKR0YxLdiCTlnrL3eMXkaPaxIf7K
	 du919invVm5rWcj3KqBctoi8dtQNUugPw9Z7h1DOx7XHgQjVfThqOofLa6onqkwNRzFbg
	 HIwl/fTstOZkxDxF+147hY/heeLqpbNa/0hUD0FL+zwvf5K5BxrFC1neVU0i9kDKI4Kps
	 hk72wMtj8L5l0MweCsmc9My7rKutDmsIXa/bC6OHxTWP4oGQDnLEJ3Nxehu+8CIcWPqKT
	 a9iiWx1Al3RqlPlvW1OBbPPt7uHkaTdpXMRdUmpfRDGMN+8ktm2QzyEr9GP3t1wh+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjlw4ig6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01BA606A339;
	Thu, 10 Dec 2026 11:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjlw4ig6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5701C1F00936;
	Thu, 10 Dec 2026 11:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900810;
	bh=gslX8uo8bmDEVHGJhH797mnlU1SfJPxIJFPw2w3H85c=;
	h=From:Subject:Date:To:Cc;
	b=mjlw4ig6ou/8h3S8XFDt+DsM5uHZ6HFCLsxVoZRgkwAuFfadmW5OkABny83+62y0F
	 7no6KmTR5nxhLTAE3TdkkbG8vTnZJZxQ/Bc9MMwuxB5aa+6ckSMSqHVBusJJ749Rq/
	 TeklIBba3SJSOTzv9+22t2ii53shZPtN2/wzKrPTpMfPzmTbBRKLpoDQLlKyx8GiLO
	 qGFtFhyfcqr0bh34a2nPEEpWKQ02i+9JUOqukXEwnitp7taOtyoRaSmw1VIyfpI+5Y
	 547T/kfaKKQxI49ve6jJRWs6Q+FtFoFowG5CG8ErSVIq5dzfRORYDS8ewe/8SDhJOO
	 ic+5H4XJdLciQ==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH v11 0/2] Add UFS Host driver support for SpacemiT K3 SoC
Date: Thu, 10 Dec 2026 11:06:30 +0000
Message-Id: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23SS27DIBAA0KtEXpdqPphPV71H1QUYSNxWcWQnV
 qsody9OpNoVLAdmHsPAtZni2MepedldmzHO/dQPxxwgPu2a7uCO+yj6kBcaAlKgoBVgxCeLS5r
 EdDmdhvEsOuMZTJTYRmpy3WmMqf++o2/vj3i6+I/YnRdoyTj003kYf+6nzrjkPXwNVPFnFCDQK
 enYeSSTXj/jeIxfz8O4b5YDZtoQVGtxzq6QLbBy5EiiKQheCQOqRnAmgHXyTOS64AtCroTN9RV
 CZiIXO/LB6sAl0W4IrHbRLrNIbdCYEEiHglAbgrBGZFew1FYr44isLQj9RyDUX0Rnwnu2ADol6
 2JBmJXA+kXygERkT62ymkKQBWE3BFXHaTMR8gyiB6sCll0grAYBV/8WLIjO2x59ZIZ/yO12+wX
 rwTs1IwMAAA==
X-Change-ID: 20260605-08-k3-ufs-support-c8b308e415e2
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Avri Altman <avri.altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Jennifer Berringer <jberring@redhat.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5258; i=dlan@kernel.org;
 h=from:subject:message-id; bh=6PpQEBgn/Gk/27YCFXiXdarAzhw36FGrLA9DDOVgrGI=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrGoe7wjUQIGjBHwH6Q2v/cBjofQmUTv7dsYt9B
 kSBJVQvmlSJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxqHuxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+29TQ/8DvlbXLAqjzBAQJn9/WPT75IkwWht1T4LypmGf9SuqC4vqbwiaJv8H
 jnaS6zUOFbnOzdHwYjoOMMRC6BQ2etya3hEmYlm71D9FQL9ICNayrFo6VVx+tXIJUUJxLg62qkF
 jhsuEZ2b3jIeZp/qJR+iQJY7sYWGt2uuz9FV/31zZR/c/W6ChbEAFIjL43fIIES8SpQZt0HZFzd
 mWR4FJKA03qOOBuRTIpx8eUlPu3V5Ie2z56HdeKbbC/28VgoGMTqTQbJq9zM6FFxU6hy1RVBNdJ
 vJmpTq5kDmtnReIVfHymCjwJQkxAY7b4K6LTcqmtOG7CFjveeZ18+A4plfqxVU8xfs7eiTKeoRd
 OEXJDf4EZh6oO0G7lWQA4jCjj2OPMb5x/0mGxAWtI+oCmUTH26LDw5UlRmKaFM2PtgfCqENw/uL
 fMWBAAzJ2i0nTaTn5Pzi1TkVFn/G4D7e2bmjc94g3yk+GlchwDRU9mGSUpK2SAuuqgVvOLJD3Js
 aup6OfBKcaxeiZUGGbsRqf7VEqOc/Oh5u7+umtTc6ERj5kr6HthdMJ61TC3Ogplj56OlevIfpfP
 UX9KBUfniWRp0c7+8ESM8o2sOm+XsFra+2EpZnbxyJWGfmCxq8yg37a3nK61SFSL8f5uvi1rsml
 MtRfJqNlyyFTPNzZppASL9XaYt4yA8=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

This series try to add UFS support for SpacemiT K3 SoC, the controller
components consists of System Bus Interface Unit, UFS Host Controller
Interface, UFS Transport Protocol Layer, UFS Host Registers, Device
Management Entity (DME), Transport Layer, Network Layer, Data Link
Layer, PHY Adapter Layer, and M-PHY Interface. A more detail functional
block diagram can be found in SpacemiT website, chapter 9.7.3 [1]

The DTS patch has been set in this series [2], Please grab and apply
if want to test.

Enable UFSHCD_CAP_KEEP_AUTO_BKOPS_ENABLED_EXCEPT_SUSPEND,
This allows the device auto-bkops to be always enabled except
during suspend (both runtime and suspend), with this feature,
the BKOPS interrupt (log below) isn't reported anymore.

[  806.710763] ufshcd-spacemit c0e00000.ufshc: ufshcd_bkops_exception_event_handler: device raised urgent BKOPS exception for bkops status 1

Link: https://spacemit.com/community/document/info?nodepath=hardware/key_stone/k3/k3_docs/k3_usermanual/09_memory_storage.md&lang=en [1]
Link: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org [2]
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Changes in v11:
- depend RESET_CONTROLLER
- use warn limited print
- handle return value of ufshcd_dme_set()
- drop ufs_spacemit_host which not used
- make ufs_spacemit_dme_attr_val as vendor specific
- rework ufs_spacemit_pwr_change_notify() for configuring M-PHY
- rework ufs_spacemit_check_hibern8(), use jiffies time delay
- Link to v10: https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org

Changes in v10:
- clean up some unncessary documentation comments
- fix check of ufs_spacemit_uniprov1p6_init()
- drop header files and macros
- drop a duplicate tag
- Link to v9: https://patch.msgid.link/20261128-08-k3-ufs-support-v9-0-d27deb096d1e@kernel.org

Changes in v9:
- return check of ufs_spacemit_dme_set()
- drop spacemit_ufs_set_dev_cap()
- log ->saved_err 
- sort macro definition
- Link to v8: https://patch.msgid.link/20261116-08-k3-ufs-support-v8-0-e3b256972dd4@kernel.org

Changes in v8:
- enable UFSHCD_CAP_KEEP_AUTO_BKOPS_ENABLED_EXCEPT_SUSPEND
- rename to "ref_clk", see explanation in patch
- add delay between enable clk & deassert reset
- respect bRefClkGatingWaitTime, add wait delay
- drop comment of ufs_hba_spacemit_vops, which got CI complaint
- rebase to v7.4-rc1
- Link to v7: https://patch.msgid.link/20261002-08-k3-ufs-support-v7-0-bb39007ff9ae@kernel.org

Changes in v7:
- check err return value of ufs_spacemit_quirk_host_pa_saveconfigtime()
- Link to v6: https://patch.msgid.link/20260921-08-k3-ufs-support-v6-0-3479768a2299@kernel.org

Changes in v6:
- drop unused macro and dev_req_params
- use global PX_xx macros
- fix axi clock name
- drop dts patch
- collect tags
- Link to v5: https://patch.msgid.link/20260916-08-k3-ufs-support-v5-0-1f5d71f1027d@kernel.org

Changes in v5:
- adjust clock names
- add runtime power support
- collect tags
- Link to v4: https://patch.msgid.link/20260908-08-k3-ufs-support-v4-0-22aa2bd97d3b@kernel.org

Changes in v4:
- fix clock and reset settings
- drop function which retrieve value of tx_lanes
- propagate return error of ufs_spacemit_dme_set()
- check return value ufs_spacemit_check_hibern8()
- drop call to ufshcd_vops_phy_initialization()
- handle compiling warning if CONFIG_OF not enabled
 add __maybe_unused to ufs_spacemit_of_match
- Link to v3: https://patch.msgid.link/20260806-08-k3-ufs-support-v3-0-037fb322acdb@kernel.org

Changes in v3:
- collect tags
- fix dt-binding warning reported-by sashiko
- fix low freq in opp-2 table
- fix err checking in check_hibern8()
- propagate err code in link_startup_notify()
- update documents for event_notify()
- ufs clock driver is merged into v7.3-rc1, update cover letter
- Link to v2: https://patch.msgid.link/20260725-08-k3-ufs-support-v2-0-45036a2a2418@kernel.org

Changes in v2:
- fix missing interrupts property
- move ufs node to k3-com260.dtsi
- convert freq-table-hz to operating-points-v2
- rework reset_control, fix header and drop global variable
- drop dump_host_regs() debug interface
- converge and refactor dme_set() operations
- massive reduce of busy delay() loops
- drop vendor specific hce_enable_notify(), fallback to default
- drop unused member from struct ufs_spacemit_host
- add COMPILE_TEST support to Kconfig
- comment style fix
- Link to v1: https://patch.msgid.link/20260702-08-k3-ufs-support-v1-0-1a64a3ab128f@kernel.org

---
Yixun Lan (2):
      scsi: ufs: spacemit: dt-bindings: Add UFS controller for K3 SoC
      scsi: ufs: spacemit: k3: Add UFS Host Controller driver

 .../devicetree/bindings/ufs/spacemit,k3-ufshc.yaml |  56 ++
 drivers/ufs/host/Kconfig                           |  13 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/ufs-spacemit.c                    | 610 +++++++++++++++++++++
 drivers/ufs/host/ufs-spacemit.h                    |  52 ++
 5 files changed, 732 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260605-08-k3-ufs-support-c8b308e415e2

Best regards,
--  
Yixun Lan <dlan@kernel.org>

