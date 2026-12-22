Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9332F606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 12:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wR1o7pUf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtwC40HBkz2yqN;
	Tue, 22 Dec 2026 23:57:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797944255;
	cv=none; b=hmSeXdCXjvqrslcttXgispBAlOwfVKASyNZO5pSEyrQB83xZJ1H4KDX6ESj+rKLVV+2HAuNt15qTo46y88tfLEIagmc8oFaJE3RNtbo0SpQj3aDH6o5jLW9+88pH3bUmiS1XdMkIn3jALeJ+eKkFw7Fu8KTARso1Q7pKLToZFX9lyUe6yp50QdryllsSNm4kwvTpW92N4ctv/1r2jYqGKB6MNuknIJZzbAR2MkVChlr8fU0gx/46j8w3AP5yGrbarqrOff4nqUHKTuhIG9VYY7rvCOFZSqYphowSyH7mujRmHaSCfdk9iTEuwxTS4qJglATRPIr+qC4+4U9sBbZcbw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797944255; c=relaxed/relaxed;
	bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=jisMwQm9xflgLsqm9CqzcKbXO31i+sHztDkomF7h5etpKq1gk3Exzi8midJI8BA3+GVfItlRSjDI+hWAnRUXFNUzJs6BkG1eUkcs4XaYhOtZu6BMZXv9KwVkdKiCrmZksLSnBXz5pRnGSDzsYirk/69WcXsngfdg27/1HwFRDJs/vrumAYzk1QpqQ+rg38rrBvTj3el6BL80b8ydvk2oIr/WE0PmcsCRgfVOdTbasxnRuv1udH8NT7nClBvkNQi3qWLcGO1AeJsBRd/rCK1F+9OUoJtwDaWA+AyItif9C2i26r3uOy/4ATbYLUOLxjGcsYD48QN1yYe3cKsTrOFm1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wR1o7pUf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=yigejiang86@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wR1o7pUf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=yigejiang86@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com [IPv6:2607:f8b0:4864:20::102f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtwC3021nz2yjn
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 23:57:34 +1100 (AEDT)
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so347455a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944252; x=1798549052; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=wR1o7pUfwQuMLsKaOrCHrI7KUXUwxR64Uvv7iExB3D3yIYf9zG9mMpUPrN2Kl+Wf//
         UiE8+PN1pp8RuJbe2EeR7tBEzgmWjIKNhz02OpIrSof3rj/K/CvT/tTTYbUZy3RLNybL
         j2FRj1iKkHsoWOgCXJrEDpuf5OyWSXdKbmMtgI8MJQQrFyyYu+oJRgBN0W7W2vT9Ywbg
         t46EQh4vPyX0XMiO13ETE7CTpCZRgOVJF2LnlrmU13Th0JtombbrQfo8cWEScPsO/dwx
         r52uN5MhdFJabU/rzbtJHBs/By96Nt3LNOjU88auME5gDySuFMtzqsQOzzIV1nWhKh6e
         Btww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944252; x=1798549052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=zf3H9FUoSTiy3oe9kK2J5IeCd0QSuzC651+dz+miCGPb9dfhzh52H6DgUp2R21phZ0
         AXgtvUsnq6OqrchhOT1y5fPUMw0TWfR+wQMHH5e1X2O/nGD4FUd2/MrLlNaBNscBo3V/
         wmtdRCQawOflmA58WgF9vvSE4Geq/V/YHCWZ8EZeGlk094APfjKeDDcB9gMz8hDb3GZA
         HqhoE5gvON0N8PlGvYqfyY+4kUKhbRx2guglm60QJ636GN5iLlYcNmtuCGR64ww+YtS1
         AKZKpZ2KmAunuYE7qnpJs2KjfIdhcqddJxdFxwDsmkGT8iJDFqjTQVaDwEPfKcein23p
         Iv1w==
X-Forwarded-Encrypted: i=1; AL+hErHYFy/34zQkDk3f8xyBI1giFkpUWXCr1JmqWhvSzZWawsdf7Jn8OUafroZRsfgJpjSp7KHhnY00ppSqRp8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGsWr8mlu7Hy+/hf+KR+Q8v7lT67w2ZWtUbGCI/QoyBDfKIG/Xm
	umhUIpLZ0SpQcSlz3fRGAgQD8zHxQmXKfGC/uCQ3n1bYYwn3jbBIpqFejlh+
X-Gm-Gg: AZFdTZeHUzQCudTpbBQMwaAN9Un6NwvzG4BrncepzUzbDXSRaARcLLRo4rJ4wq30aUn
	9ATA2d3Mwe88l6CDGEqk8g/o/voqpr2ku0uYeL9rL6ENZYghahKsrbdG9dElg/gktmg0K6i4lg6
	2g+qPcFA6evOhOlgQu6aSgPk2+BByOQ+JvpFK6RXNOqpRNP/SQr2iq+AV4N4qY0AKh/DrARbNI7
	3vPlRwRBhtF3A7EEzVTOhvk3gb9OVuyqVwqJESoeC8Ncna8qXBa07zCuwTwBOkNCgjQbQUGNrNr
	Me+FiMYaajN3PfF87Y8Axgw6fh25OfCF2ippS+WAyVfDbfMThTK41iHg8rIV7deWnRbdgnLsIVs
	x9tl+lhJJEDyBncJHuOsZVtlGTOtLHDrOzR2m2hWveyepMF/0UFXmvtIj7A3hHAcn3PjjnE4KKa
	0xxbr4bLuZopuxfVVRULECofvbP1WylpFV9t0RQ7Y6ucQYC1pwvO4Ghw5tIX1XFEdZyPRexN22R
	Hg6ByXiSbv/6gN4CyQLtpWzyu5Y7dlUWB4UAQgcZWkMJRF8iYXguP5YTlMVM2snzYKSbwfAnulE
	GQE35qNVugWHSWJbLpjn2E5OhkSdGZvBCvnhOPI6iA8WrFYE4603tw4XcWaxnRgaNTHyNyBZdCp
	WQbCFyZjXHTE8AHhimm4pzTN3wBsOEA2yOfY=
X-Received: by 2002:a17:90b:2686:b0:3b9:8f72:7f03 with SMTP id 98e67ed59e1d1-3bbbbbc76e1mr1637190a91.56.1797944252090;
        Tue, 22 Dec 2026 04:57:32 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm16872084a91.16.2026.12.22.04.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:57:31 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tty: hvcs: check the tty_port_get() result in hvcs_get_by_index()
Date: Tue, 22 Dec 2026 20:57:26 +0800
Message-ID: <rc-900-20261210-vc-427-50f92d8d8a3a@gmail.com>
X-Mailer: git-send-email 2.50.1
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
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hvcs_get_by_index() ignores the return value of tty_port_get(). An
hvcs_struct is unlinked from hvcs_structs only in hvcs_destruct_port(),
after its last port reference is gone, so an open that finds it in
that window takes no reference. hvcs_install() then uses the
hvcs_struct while hvcs_destruct_port() frees it, stores it in
tty->driver_data and later drops a reference it never took. Root can
hit this by removing a vty-server adapter (DLPAR or unbind) while
/dev/hvcsN with the same index is being opened.

Return the hvcs_struct only if tty_port_get() succeeded, so that
hvcs_install() fails with -ENODEV as it does for a missing adapter.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: powerpc64 (ppc64_defconfig), GCC 14.2, W=1, CONFIG_PPC64=y CONFIG_PPC_PSERIES=y CONFIG_HVC_CONSOLE=y CONFIG_HVCS=m (object only, no new warnings).
Not runtime-tested.
Trigger: an open of /dev/hvcsN racing the final tty_port_put() of the same hvcs_struct, e.g. root removing the vty-server adapter (DLPAR or unbind from hvcs); PowerVM LPARs hosting vty-server adapters only, narrow window, both sides normally need root.
Found by our LLM-integrated static analysis tool under development.

 drivers/tty/hvc/hvcs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvcs.c b/drivers/tty/hvc/hvcs.c
index b94d59fa3627..43179072fb47 100644
--- a/drivers/tty/hvc/hvcs.c
+++ b/drivers/tty/hvc/hvcs.c
@@ -1037,16 +1037,21 @@ static int hvcs_enable_device(struct hvcs_struct *hvcsd, uint32_t unit_address,
 static struct hvcs_struct *hvcs_get_by_index(int index)
 {
 	struct hvcs_struct *hvcsd;
+	struct tty_port *port;
 	unsigned long flags;
 
 	spin_lock(&hvcs_structs_lock);
 	list_for_each_entry(hvcsd, &hvcs_structs, next) {
 		spin_lock_irqsave(&hvcsd->lock, flags);
 		if (hvcsd->index == index) {
-			tty_port_get(&hvcsd->port);
+			/*
+			 * hvcsd stays on hvcs_structs until hvcs_destruct_port(),
+			 * so its last reference may already be gone.
+			 */
+			port = tty_port_get(&hvcsd->port);
 			spin_unlock_irqrestore(&hvcsd->lock, flags);
 			spin_unlock(&hvcs_structs_lock);
-			return hvcsd;
+			return port ? hvcsd : NULL;
 		}
 		spin_unlock_irqrestore(&hvcsd->lock, flags);
 	}

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a

