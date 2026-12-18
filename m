Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6169606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SvSi3MKf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCxh1PsWz3bfV;
	Fri, 18 Dec 2026 14:36:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1048"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797565000;
	cv=none; b=UdB8Ac8/kjHXXfUFiMg/TyW0Ixkc6fHWg/HlWhbE2foTP/nLE1sIJcnRyMTFt6dUXhVcPDEMhYhJfkF5P0yo1GL0TV4iF6GzpOD/htLKbN3ZbX13uneWuazteHGvpPPt/PYH7b+1b7H/mQlwVoVZAiNvcGG5sQlqreMssyLUnxcvYw+5+Cx3+P9G6Nuem36wzkSwtVuPSKMlF834TM0tDAB5ipyzSkmpYWpijkGZRk9dNIXFpigUHABgTDAeoRRG1YxHhuZvS1hKnoB8chopQ+0uMYxfuLj1oEgJ0O9iwz4GNt7E9OY7JVIkD6cE9L8hDm9Qzq67iwyBDwCb0Taz+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797565000; c=relaxed/relaxed;
	bh=9W08O19wh7mSQJJD2zMy9HCtiGRfQJuMAQV87aO9kkQ=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=d5VUTGiCc1ryVEzXckmDAqGpL5He0bokzVi7iuUUcPkfUb0g0P3sTsWZ3+1mJVzQoeYzEH21XwTmEZ8B167LgfkQREsVl92ADiR02KSexgxKIwrlFqhHqcSOURFT0g0L+gDAXzHuvN4R2nEhG2tntAfg3E7WxlkDlz9dL/C9xtSBNf6ootHOGDyk9oszg90L10XAsb4geDqpqqOtwApRs3Hgy42RQbGnltV5duS4C7XEvhKXfuz3Xt6WVyvpHlKEwXT29BRo1GXnb265aDbMZ5zhQuzcz8+AxesstKBtJdG925aDa2DkOloe1+5o1sEjWaySLcznig5sFg74smxOgQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SvSi3MKf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com; envelope-from=3rkokaw0kdis6p8w3s46xdp2zv33v0t.r310x29c44r-sta0x787.3e0pq7.36v@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SvSi3MKf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com; envelope-from=3rkokaw0kdis6p8w3s46xdp2zv33v0t.r310x29c44r-sta0x787.3e0pq7.36v@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com [IPv6:2607:f8b0:4864:20::1048])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCxf63wLz3bt9
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:36:38 +1100 (AEDT)
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1367279a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564997; x=1798169797; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W08O19wh7mSQJJD2zMy9HCtiGRfQJuMAQV87aO9kkQ=;
        b=SvSi3MKfkix7kIIw9eBz4BJwrx6WHZVeJutT1dIOtSN1FT2vpvRVjBFFaaQX3V3/3m
         sQ9IaKdUfO28TCzxXNew1853YbJDLZ1ckFwDJrNSrESzPYPywhEbLXo16XQJ134vqTze
         yDUo3OFvfnxE2Tbml6PtV2lQpGCtJDlBqISbGQWst9+U4rh8Bc4IMBI80TpWtKF8f7w1
         y2Z8GGH69MjtKonSu9nP5S3dVKkTEPNrpih/nsp6pqCJ3m2NjxrSqfny97dzFLwqcLAQ
         Iy9uVw5W/XLnN5yhoHwaSXtUbvRUFsg9O2FyAkZHq8R0pVcRXQc885BD7qCzPrIFWAGV
         7g3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564997; x=1798169797;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9W08O19wh7mSQJJD2zMy9HCtiGRfQJuMAQV87aO9kkQ=;
        b=imYsL1TLlFUxDvsXbojXhJHWlgZZWeCJ9emiIhe4WXYdrCicAgonF8EI2oYXlMA4UY
         FfakOyVCbaxvpuh5/OM3PnDgB33Jn1AiG3Rre8e1qpFv8OwDlE4I39UwV5MYT/V1Feuz
         ERaEhLl8Hbt6SmHzqIldpWo+Cld+yCxM7Ck2K0YRwiwZQOb7CIgtVXHWXYQkGaCg5ENq
         XeGxZWdqhRKbd0uYujr9v7D7x/Wyqj7x84OQurrJpkWH4SssPMgu2lQNkuCDKeesSPBg
         Tl68o8BlXdUTAHcozNz8h5oSXcXhHci5hgMcikn04L4Tjshg8tPt03qtiB8Ka/yy3Ou5
         U4cw==
X-Forwarded-Encrypted: i=1; AL+hErEhqwVpsh/FwFg4L0zWZLMGFL9+Byu5DB45/uki6xScXgw6ndlFpd2vklBNhtPPrqfEQZp9k95cWu8MkQ4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGRaFKJ9enZvzu4lJ/w1dGR2SYmiiFI6p69mFB8NF8MIPMTBfYD
	vnH45FT47RkGAfVejSpQia1pWnuc3xU0gt8avselTC8ZmACFYk0cpwJmww+rMNfOvaWUjRx+hCd
	/k9Rp27TY7X/lqZfmr/7YMNLw3Dgdc2Qp3w==
X-Received: from pjk16.prod.google.com ([2002:a17:90b:5590:b0:3b4:861e:fb4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a8a:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3b97cd035fbmr2136925a91.9.1797564996344;
 Thu, 17 Dec 2026 19:36:36 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:29 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-5-rathodpriyank@google.com>
Subject: [PATCH 4/4] PCI/ERR: Mark devices disconnected if reset fails
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When pcie_do_recovery() fails because reset_subordinates() attempted a
reset and it failed (returning PCI_ERS_RESULT_DISCONNECT), the devices'
drivers get error_detected(pci_channel_io_perm_failure), but the devices
stay in pci_channel_io_frozen or pci_channel_io_normal.
pci_dev_is_disconnected() remains false, so the drivers' teardown and a
subsequent unbind continue accessing devices that did not come back from
reset, or whose BARs and Command register are at reset defaults.  MMIO
accesses then target unassigned addresses and can raise further,
possibly fatal, errors.

When reset_subordinates() returns PCI_ERS_RESULT_DISCONNECT, mark the
affected devices disconnected before clearing error status on @dev,
dropping their runtime PM references, and notifying their drivers:

- Run pci_ers_disconnect() before the host->native_aer status-clearing
  block, so a dead subordinate endpoint or RCiEP @dev is already marked
  disconnected and config reads/writes to it are skipped (avoiding
  spurious errors after aer_root_reset() re-enabled AER IRQs), while a
  live Port or RCEC @dev is untouched and still has its status cleared.
- Iterate only over the pre-reset snapshot @devs under pci_bus_sem
  without acquiring device_lock(), skipping devices with PCI_DEV_REMOVED
  set.  Walking @devs rather than the live bridge->subordinate bus
  avoids racing with pciehp re-enumeration and disconnecting a newly
  hot-added healthy replacement device, while still stopping a
  concurrent driver ->remove() right away and keeping DOE mailboxes safe
  from pci_destroy_dev() teardown.
- Add pci_walk_bus_direct_vfs_locked() to walk VFs on a bus and its
  direct bridgeless virtual child buses without recursing into bridged
  subordinates.  Sort PFs by immutable (bus, dev) pointer addresses
  outside pci_bus_sem and deduplicate each distinct pf->bus so multi-PF
  and ARI SR-IOV buses are scanned once per pass in O((D + V) log P)
  rather than quadratically per PF, covering both SR-IOV VFs on
  bridgeless virtual buses below a Port and VFs of an RCiEP PF whose FLR
  failed (PCIe r7.0 sec 7.5.3.4: performing FLR on a PF clears VF Enable
  so its VFs no longer exist).  In pci_ers_disconnect(), preserve @devs
  DFS walk order by sorting PFs in a separate inline-32 / unlocked
  memalloc_noio-scoped kvmalloc_array() array (falling back to sorted
  32-PF batches on -ENOMEM).
- After notifying @devs (which acquires and releases device_lock() on
  every PF in @devs, draining any in-flight sriov_enable() on those PFs)
  and before releasing its references via pci_ers_put_devs(), notify any
  remaining non-removed SR-IOV VFs of disconnected PFs in @devs that
  were not in @devs (virtual-bus VFs, RCiEP VFs, and late VFs added by a
  drained sriov_enable(), marking late VFs disconnected under
  pci_bus_sem) via pci_ers_notify_extra_vfs():
  - Fast-path return when @devs contains no PFs; otherwise sort
    @devs->devs in place by (bus, dev) outside pci_bus_sem for per-bus
    deduplication and O(log N) binary search membership checks (only
    order-independent pci_ers_put_devs() remains).
  - Collect extra VFs into a single-pass snapshot (inline 32-entry
    buffer with unlocked memalloc_noio-scoped kvmalloc_array() and
    overflow retry for larger hierarchies) with a zero-allocation
    sorted-BDF batch fallback (checking O(1) BDF window bounds before
    O(log N) lookup) on -ENOMEM.
- Don't mark a Root Port or Downstream Port itself, which is not reset,
  or an RCEC, whose AER service would then misinterpret all-ones Root
  Error Status reads.
- Do not mark devices disconnected when no reset was attempted
  (PCI_ERS_RESULT_NONE) or when reset_subordinates() succeeded
  (PCI_ERS_RESULT_RECOVERED): after a successful reset,
  report_slot_reset() may have run and drivers may have restored config
  space and re-enabled Bus Master DMA and MSI-X.  Marking live devices
  disconnected would drop config writes in pci_clear_master() and
  do_pci_disable_device() and cause pci_msix_shutdown() to return early,
  leaving DMA and MSI-X enabled across teardown and unbind.

This is a user-visible change for devices whose reset failed: once
marked disconnected, their config space reads return ~0, writes are
dropped, and a driver bound later cannot use them.  Only removing the
device (sysfs "remove", hot-unplug) and rescanning brings it back.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/bus.c      |  33 +++
 drivers/pci/pci.h      |   3 +
 drivers/pci/pcie/err.c | 538 ++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 573 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index cba6e8d32515..55d70f411646 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -627,6 +627,39 @@ void pci_walk_bus_locked(struct pci_bus *top, int (*cb)(struct pci_dev *, void *
 	__pci_walk_bus(top, cb, userdata);
 }
 
+int pci_walk_bus_direct_vfs_locked(struct pci_bus *bus,
+				   int (*cb)(struct pci_dev *, void *),
+				   void *userdata)
+{
+	struct pci_bus *child;
+	struct pci_dev *dev;
+	int ret;
+
+	lockdep_assert_held(&pci_bus_sem);
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (!dev->is_virtfn)
+			continue;
+		ret = cb(dev, userdata);
+		if (ret)
+			return ret;
+	}
+
+	list_for_each_entry(child, &bus->children, node) {
+		if (child->self)
+			continue;
+		list_for_each_entry(dev, &child->devices, bus_list) {
+			if (!dev->is_virtfn)
+				continue;
+			ret = cb(dev, userdata);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
 struct pci_bus *pci_bus_get(struct pci_bus *bus)
 {
 	if (bus)
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index c7090e358afe..f2e80bab03d5 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -573,6 +573,9 @@ void pci_walk_bus_vfs(struct pci_bus *top, int (*cb)(struct pci_dev *, void *),
 		      void *userdata);
 void pci_walk_pf_vfs(struct pci_dev *pf, int (*cb)(struct pci_dev *, void *),
 		     void *userdata);
+int pci_walk_bus_direct_vfs_locked(struct pci_bus *bus,
+				   int (*cb)(struct pci_dev *, void *),
+				   void *userdata);
 
 const char *pci_resource_name(struct pci_dev *dev, unsigned int i);
 bool pci_resource_is_optional(const struct pci_dev *dev, int resno);
diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index 81268b445b58..e2aecc145a66 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -20,6 +20,7 @@
 #include <linux/aer.h>
 #include <linux/sched/mm.h>
 #include <linux/slab.h>
+#include <linux/sort.h>
 #include <linux/string.h>
 #include "portdrv.h"
 #include "../pci.h"
@@ -522,6 +523,526 @@ static void pci_ers_clear_aer_status(struct pci_dev *dev, bool fatal,
 		pm_runtime_put(&dev->dev);
 }
 
+/*
+ * Mark @dev disconnected unless it is already disconnected or being destroyed.
+ * pci_destroy_dev() sets PCI_DEV_REMOVED, then unlinks the device under
+ * pci_bus_sem before freeing its DOE mailboxes.  Must be called with
+ * pci_bus_sem held.
+ */
+static int pci_ers_set_disconnected(struct pci_dev *dev, void *unused)
+{
+	if (!test_bit(PCI_DEV_REMOVED, &dev->priv_flags) &&
+	    !pci_dev_is_disconnected(dev))
+		pci_dev_set_disconnected(dev, NULL);
+
+	return 0;
+}
+
+/*
+ * Total order by immutable (bus, dev) pointer addresses.  Does not dereference
+ * ->bus, so it is safe outside pci_bus_sem as long as both devices remain
+ * pinned.
+ */
+static int pci_ers_cmp_dev(const void *a, const void *b)
+{
+	const struct pci_dev *da = *(const struct pci_dev * const *)a;
+	const struct pci_dev *db = *(const struct pci_dev * const *)b;
+	unsigned long ba = (unsigned long)da->bus;
+	unsigned long bb = (unsigned long)db->bus;
+
+	if (ba < bb)
+		return -1;
+	if (ba > bb)
+		return 1;
+	if ((unsigned long)da < (unsigned long)db)
+		return -1;
+	if ((unsigned long)da > (unsigned long)db)
+		return 1;
+	return 0;
+}
+
+static bool pci_ers_dev_after(const struct pci_dev *a, const struct pci_dev *b)
+{
+	unsigned long ba = (unsigned long)a->bus;
+	unsigned long bb = (unsigned long)b->bus;
+
+	if (ba != bb)
+		return ba > bb;
+	return (unsigned long)a > (unsigned long)b;
+}
+
+/* @ed->devs must be sorted by (bus, dev) via pci_ers_cmp_dev(). */
+static bool pci_ers_devs_contains(const struct pci_ers_devs *ed,
+				  const struct pci_dev *dev)
+{
+	unsigned long target_bus = (unsigned long)dev->bus;
+	unsigned long target_dev = (unsigned long)dev;
+	unsigned int lo = 0, hi = ed->nr;
+
+	while (lo < hi) {
+		unsigned int mid = lo + (hi - lo) / 2;
+		const struct pci_dev *cur = ed->devs[mid];
+		unsigned long cur_bus = (unsigned long)cur->bus;
+		unsigned long cur_dev = (unsigned long)cur;
+
+		if (cur_bus == target_bus && cur_dev == target_dev)
+			return true;
+		if (cur_bus < target_bus ||
+		    (cur_bus == target_bus && cur_dev < target_dev))
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+
+	return false;
+}
+
+struct pci_ers_vf_walk {
+	const struct pci_ers_devs *pfs;
+	const struct pci_ers_batch *batch;
+	int (*cb)(struct pci_dev *dev, void *data);
+	void *userdata;
+};
+
+static int pci_ers_vf_walk_cb(struct pci_dev *vf, void *data)
+{
+	struct pci_ers_vf_walk *w = data;
+	struct pci_dev *pf;
+
+	if (w->batch) {
+		u16 bdf = pci_dev_id(vf);
+
+		/*
+		 * Check O(1) BDF window bounds before O(log N) @pfs lookup so
+		 * already-processed and out-of-window VFs perform zero binary
+		 * searches under pci_bus_sem.
+		 */
+		if (bdf < w->batch->min_bdf)
+			return 0;
+		if (w->batch->nr == ARRAY_SIZE(w->batch->devs) &&
+		    bdf >= w->batch->bdfs[w->batch->nr - 1])
+			return 0;
+	}
+
+	pf = pci_physfn(vf);
+	if (!pf->is_physfn ||
+	    test_bit(PCI_DEV_REMOVED, &pf->priv_flags) ||
+	    !pci_dev_is_disconnected(pf) ||
+	    !pci_ers_devs_contains(w->pfs, pf))
+		return 0;
+
+	return w->cb(vf, w->userdata);
+}
+
+/*
+ * Walk VFs belonging to disconnected non-removed PFs in @ed, scanning each
+ * distinct pf->bus and its direct bridgeless virtual child buses once.
+ * @ed->devs must be sorted by (bus, dev) via pci_ers_cmp_dev().  When @batch
+ * is non-NULL, out-of-window VFs are skipped in O(1) before probing @ed.
+ * Observing !PCI_DEV_REMOVED on a PF under pci_bus_sem guarantees pf->bus has
+ * not been torn down.
+ */
+static void pci_ers_walk_pf_vfs_locked(const struct pci_ers_devs *ed,
+				       const struct pci_ers_batch *batch,
+				       int (*cb)(struct pci_dev *, void *),
+				       void *userdata)
+{
+	struct pci_ers_vf_walk w = {
+		.pfs = ed,
+		.batch = batch,
+		.cb = cb,
+		.userdata = userdata,
+	};
+	struct pci_bus *last_bus = NULL;
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *pf = ed->devs[i];
+
+		if (!pf->is_physfn ||
+		    test_bit(PCI_DEV_REMOVED, &pf->priv_flags) ||
+		    !pci_dev_is_disconnected(pf))
+			continue;
+
+		if (pf->bus == last_bus)
+			continue;
+		last_bus = pf->bus;
+
+		if (pci_walk_bus_direct_vfs_locked(last_bus,
+						   pci_ers_vf_walk_cb, &w))
+			break;
+	}
+}
+
+static void pci_ers_disconnect_snapshot_locked(struct pci_dev *bridge,
+					       const struct pci_ers_devs *ed)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *d = ed->devs[i];
+
+		if (d == bridge && pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+			continue;
+
+		pci_ers_set_disconnected(d, NULL);
+	}
+}
+
+static void pci_ers_pfs_batch_add(struct pci_dev *pf, struct pci_ers_devs *pfs,
+				  const struct pci_dev *after)
+{
+	unsigned int i;
+
+	if (after && !pci_ers_dev_after(pf, after))
+		return;
+	if (pfs->nr == pfs->max &&
+	    !pci_ers_dev_after(pfs->devs[pfs->nr - 1], pf))
+		return;
+
+	for (i = 0; i < pfs->nr; i++) {
+		if (pf == pfs->devs[i])
+			return;
+		if (pci_ers_dev_after(pfs->devs[i], pf))
+			break;
+	}
+
+	if (pfs->nr < pfs->max) {
+		if (i < pfs->nr)
+			memmove(&pfs->devs[i + 1], &pfs->devs[i],
+				(pfs->nr - i) * sizeof(*pfs->devs));
+		pfs->nr++;
+	} else if (i + 1 < pfs->nr) {
+		memmove(&pfs->devs[i + 1], &pfs->devs[i],
+			(pfs->nr - 1 - i) * sizeof(*pfs->devs));
+	}
+	pfs->devs[i] = pf;
+}
+
+static void pci_ers_disconnect_pfs_oom(struct pci_dev *bridge,
+				       const struct pci_ers_devs *ed,
+				       struct pci_ers_devs *pfs)
+{
+	const struct pci_dev *after = NULL;
+	unsigned int i;
+
+	pfs->devs = pfs->inline_devs;
+	pfs->max = ARRAY_SIZE(pfs->inline_devs);
+
+	for (;;) {
+		pfs->nr = 0;
+		for (i = 0; i < ed->nr; i++) {
+			struct pci_dev *d = ed->devs[i];
+
+			if (d == bridge &&
+			    pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+				continue;
+			if (d->is_physfn)
+				pci_ers_pfs_batch_add(d, pfs, after);
+		}
+
+		if (!pfs->nr)
+			break;
+
+		down_read(&pci_bus_sem);
+		pci_ers_walk_pf_vfs_locked(pfs, NULL,
+					   pci_ers_set_disconnected, NULL);
+		up_read(&pci_bus_sem);
+
+		after = pfs->devs[pfs->nr - 1];
+	}
+}
+
+/*
+ * Mark all non-removed devices in the pre-reset snapshot @ed and their SR-IOV
+ * VFs (including VFs on bridgeless virtual buses and VFs of an RCiEP PF)
+ * disconnected without acquiring device_lock(), so a concurrent driver
+ * ->remove() stops accessing dead hardware right away.  Walking @ed rather
+ * than the live bridge->subordinate bus avoids racing with pciehp
+ * re-enumeration and disconnecting a newly hot-added replacement device, while
+ * sorting PFs by (bus, dev) lets pci_ers_walk_pf_vfs_locked() scan each
+ * distinct pf->bus once without disturbing @ed's DFS walk order.  A Port is
+ * not reset itself, and marking an RCEC disconnected would make its AER
+ * service misinterpret all-ones Root Error Status reads.
+ */
+static noinline void pci_ers_disconnect(struct pci_dev *bridge,
+					const struct pci_ers_devs *ed)
+{
+	struct pci_ers_devs pfs;
+	unsigned int nr_pfs = 0;
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *d = ed->devs[i];
+
+		if (d == bridge && pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+			continue;
+		if (d->is_physfn)
+			nr_pfs++;
+	}
+
+	if (!nr_pfs) {
+		down_read(&pci_bus_sem);
+		pci_ers_disconnect_snapshot_locked(bridge, ed);
+		up_read(&pci_bus_sem);
+		return;
+	}
+
+	if (nr_pfs <= ARRAY_SIZE(pfs.inline_devs)) {
+		pfs.devs = pfs.inline_devs;
+	} else {
+		unsigned int noio = memalloc_noio_save();
+
+		pfs.devs = kvmalloc_array(nr_pfs, sizeof(*pfs.devs),
+					  GFP_KERNEL);
+		memalloc_noio_restore(noio);
+		if (!pfs.devs) {
+			down_read(&pci_bus_sem);
+			pci_ers_disconnect_snapshot_locked(bridge, ed);
+			up_read(&pci_bus_sem);
+			pci_ers_disconnect_pfs_oom(bridge, ed, &pfs);
+			return;
+		}
+	}
+
+	pfs.nr = 0;
+	pfs.max = nr_pfs;
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *d = ed->devs[i];
+
+		if (d == bridge && pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+			continue;
+		if (d->is_physfn)
+			pfs.devs[pfs.nr++] = d;
+	}
+
+	if (pfs.nr > 1)
+		sort(pfs.devs, pfs.nr, sizeof(*pfs.devs), pci_ers_cmp_dev,
+		     NULL);
+
+	down_read(&pci_bus_sem);
+	pci_ers_disconnect_snapshot_locked(bridge, ed);
+	pci_ers_walk_pf_vfs_locked(&pfs, NULL, pci_ers_set_disconnected, NULL);
+	up_read(&pci_bus_sem);
+
+	if (pfs.devs != pfs.inline_devs)
+		kvfree(pfs.devs);
+}
+
+static bool pci_ers_has_physfn(const struct pci_ers_devs *ed)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++)
+		if (ed->devs[i]->is_physfn)
+			return true;
+
+	return false;
+}
+
+struct pci_ers_extra_ctx {
+	const struct pci_ers_devs *notified;
+	struct pci_ers_devs *extra;
+	unsigned int count;
+	bool overflow;
+};
+
+static int pci_ers_count_extra_vf(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_extra_ctx *ctx = data;
+
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags) ||
+	    pci_ers_devs_contains(ctx->notified, dev))
+		return 0;
+
+	/*
+	 * A concurrent sriov_enable() on a disconnected PF in @notified that
+	 * was drained by report_perm_failure_detected(pf) may have added VFs
+	 * in pci_channel_io_normal after pci_ers_disconnect() ran; mark them
+	 * disconnected now under pci_bus_sem.
+	 */
+	pci_ers_set_disconnected(dev, NULL);
+
+	ctx->count++;
+	return 0;
+}
+
+static int pci_ers_add_extra_vf(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_extra_ctx *ctx = data;
+
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags) ||
+	    pci_ers_devs_contains(ctx->notified, dev))
+		return 0;
+
+	pci_ers_set_disconnected(dev, NULL);
+
+	/*
+	 * A concurrent pci_bus_sem reader can disconnect another PF via
+	 * lockless xchg() between the count and add walks; signal overflow so
+	 * the caller retries cleanly without hitting WARN_ON_ONCE.
+	 */
+	if (ctx->extra->nr == ctx->extra->max) {
+		ctx->overflow = true;
+		return 1;
+	}
+
+	ctx->extra->devs[ctx->extra->nr++] = pci_dev_get(dev);
+	return 0;
+}
+
+static int pci_ers_get_extra_vfs(const struct pci_ers_devs *notified,
+				 struct pci_ers_devs *extra)
+{
+	struct pci_dev **devs = extra->inline_devs;
+	unsigned int cap = ARRAY_SIZE(extra->inline_devs);
+	struct pci_ers_extra_ctx ctx = {
+		.notified = notified,
+		.extra = extra,
+	};
+
+	extra->devs = extra->inline_devs;
+	extra->nr = 0;
+	extra->max = 0;
+
+	for (;;) {
+		struct pci_dev **new_devs;
+		unsigned int new_cap;
+		unsigned int noio;
+
+		down_read(&pci_bus_sem);
+		ctx.count = 0;
+		pci_ers_walk_pf_vfs_locked(notified, NULL,
+					   pci_ers_count_extra_vf, &ctx);
+		if (ctx.count <= cap) {
+			ctx.overflow = false;
+			if (ctx.count) {
+				extra->devs = devs;
+				extra->max = cap;
+				pci_ers_walk_pf_vfs_locked(notified, NULL,
+							   pci_ers_add_extra_vf,
+							   &ctx);
+			}
+			up_read(&pci_bus_sem);
+			if (ctx.overflow) {
+				pci_ers_put_devs(extra);
+				extra->devs = extra->inline_devs;
+				extra->nr = 0;
+				extra->max = 0;
+				devs = extra->inline_devs;
+				cap = ARRAY_SIZE(extra->inline_devs);
+				continue;
+			}
+			if (!ctx.count && devs != extra->inline_devs)
+				kvfree(devs);
+			return 0;
+		}
+		up_read(&pci_bus_sem);
+
+		if (devs != extra->inline_devs)
+			kvfree(devs);
+
+		/* Grow geometrically to avoid O(N) retry churn during SR-IOV enable. */
+		new_cap = cap <= UINT_MAX / 2 ? max(ctx.count, cap * 2) :
+						ctx.count;
+
+		/* Reclaim may depend on I/O to an affected device. */
+		noio = memalloc_noio_save();
+		new_devs = kvmalloc_array(new_cap, sizeof(*new_devs),
+					  GFP_KERNEL);
+		memalloc_noio_restore(noio);
+		if (!new_devs)
+			return -ENOMEM;
+
+		devs = new_devs;
+		cap = new_cap;
+	}
+}
+
+struct pci_ers_extra_batch {
+	struct pci_ers_batch batch;
+	const struct pci_ers_devs *notified;
+};
+
+static int pci_ers_batch_add_extra_vf(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_extra_batch *eb = data;
+
+	/*
+	 * O(1) BDF window bounds have already been checked in
+	 * pci_ers_vf_walk_cb() before any @notified lookup.
+	 */
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags) ||
+	    pci_ers_devs_contains(eb->notified, dev))
+		return 0;
+
+	pci_ers_set_disconnected(dev, NULL);
+
+	return pci_ers_batch_add(dev, &eb->batch);
+}
+
+static noinline void pci_ers_notify_extra_vfs_oom(const struct pci_ers_devs *ed)
+{
+	struct pci_ers_extra_batch eb;
+	unsigned int i;
+
+	eb.notified = ed;
+	eb.batch.min_bdf = 0;
+
+	for (;;) {
+		eb.batch.nr = 0;
+
+		down_read(&pci_bus_sem);
+		pci_ers_walk_pf_vfs_locked(ed, &eb.batch,
+					   pci_ers_batch_add_extra_vf, &eb);
+		for (i = 0; i < eb.batch.nr; i++)
+			pci_dev_get(eb.batch.devs[i]);
+		up_read(&pci_bus_sem);
+
+		if (!eb.batch.nr)
+			break;
+
+		for (i = 0; i < eb.batch.nr; i++) {
+			report_perm_failure_detected(eb.batch.devs[i], NULL);
+			pci_dev_put(eb.batch.devs[i]);
+		}
+
+		eb.batch.min_bdf = (u32)eb.batch.bdfs[eb.batch.nr - 1] + 1;
+		if (eb.batch.min_bdf > 0xffff)
+			break;
+	}
+}
+
+/*
+ * Notify any SR-IOV VFs of disconnected PFs in @ed that were not in the
+ * pre-reset snapshot @ed (VFs on bridgeless virtual child buses, VFs of an
+ * RCiEP PF, or late VFs added by an in-flight sriov_enable() that was drained
+ * when report_perm_failure_detected() acquired device_lock() on the PF),
+ * marking any late VFs disconnected first.  Sorts @ed->devs in place by
+ * (bus, dev) outside pci_bus_sem for per-bus deduplication and O(log N)
+ * lookup; must be called after pci_ers_walk(@ed) and before
+ * pci_ers_put_devs(@ed) so pointers in @ed remain pinned and cannot be reused.
+ */
+static noinline void pci_ers_notify_extra_vfs(struct pci_ers_devs *ed)
+{
+	struct pci_ers_devs extra;
+
+	if (!pci_ers_has_physfn(ed))
+		return;
+
+	if (ed->nr > 1)
+		sort(ed->devs, ed->nr, sizeof(*ed->devs), pci_ers_cmp_dev,
+		     NULL);
+
+	if (pci_ers_get_extra_vfs(ed, &extra)) {
+		pci_ers_notify_extra_vfs_oom(ed);
+		return;
+	}
+
+	pci_ers_walk(&extra, report_perm_failure_detected, NULL);
+	pci_ers_put_devs(&extra);
+}
+
 pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pci_channel_state_t state,
 		pci_ers_result_t (*reset_subordinates)(struct pci_dev *pdev))
@@ -530,6 +1051,7 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	struct pci_dev *bridge;
 	struct pci_ers_report rep = { .result = PCI_ERS_RESULT_CAN_RECOVER };
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	pci_ers_result_t reset_res = PCI_ERS_RESULT_NONE;
 	struct pci_ers_devs devs;
 	int err;
 
@@ -592,7 +1114,8 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 			goto failed;
 		}
 		up_read(&pci_bus_sem);
-		if (reset_subordinates(bridge) != PCI_ERS_RESULT_RECOVERED) {
+		reset_res = reset_subordinates(bridge);
+		if (reset_res != PCI_ERS_RESULT_RECOVERED) {
 			pci_warn(bridge, "subordinate device reset failed\n");
 			goto failed;
 		}
@@ -629,6 +1152,17 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	return rep.result;
 
 failed:
+	/*
+	 * If a reset was attempted and failed, the devices did not come back
+	 * and ->slot_reset() has not run.  Mark the snapshot devices and their
+	 * SR-IOV VFs disconnected before clearing error status on @dev,
+	 * dropping runtime PM references, and notifying their drivers of the
+	 * permanent failure, so neither error status clearing nor
+	 * teardown/unbind accesses dead hardware.
+	 */
+	if (reset_res == PCI_ERS_RESULT_DISCONNECT)
+		pci_ers_disconnect(bridge, &devs);
+
 	if (host->native_aer)
 		pci_ers_clear_aer_status(dev, true, err != 0);
 
@@ -637,6 +1171,8 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	} else if (!err) {
 		pci_ers_pm_put(&devs);
 		pci_ers_walk(&devs, report_perm_failure_detected, NULL);
+		if (reset_res == PCI_ERS_RESULT_DISCONNECT)
+			pci_ers_notify_extra_vfs(&devs);
 		pci_ers_put_devs(&devs);
 	}
 

