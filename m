Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4097606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 01:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=U2ENgArB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrnk51dw6z3bZf;
	Sat, 19 Dec 2026 12:58:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1229"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797645517;
	cv=none; b=FrA8Q7+OcXBVcWiAPUBE7iQD7nNxk8XlBJlBU0w7B7vY2RsdMrmaC7I65ZcXVXAEqNfVJcNLmvCe/IlZZIxG4Irq7QLQIyLt0f3y0cGa35hF8Z/htdItHm4fUClPDKlv/j8uMpQwjlNTZkXbhhOmrpCnSGnf8wmr0yFeKsaQ/bR2y8YbW/PXwULjAWDaIHUFTbxafKtXfsF6r7gozAdalt9bTSACMlWnGC51nAc33+V35FIS2At2NqNuiPPxs0vF4K3BwMyKHcVQmHBsvZzQasDai/YqTSJ3km6vFUIx+H0VW7fXI/O4si1qFVo0Z4Z0PhvqijAgciupXkhKqBUU9g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797645517; c=relaxed/relaxed;
	bh=Zv0t/rEUSfRPBSjVKrEvKhV8gbsnd9TKee+/qYfNMWU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=UJ2c3yrrYb75+SfeD4W7F1ISp4PV13aptMXc7H7pgSvXC4yLiLcdd8ajK180h6+GlfRkofvQ0OsAUbNJAXyKW74ZDNR/pU56tWKWZGnbop+hsMkDFOvRXd9z4r/Ke1xgD09xiABQ7bD5HD3kH1JdxhmyE/lNZZ6M2EgmoTIaoQSCnDe9WZwU9Zu0Yjn6GwBc4BOS0dhw1/jOavujRtW7LFjEdgC+H4DnkdYfXqxyZzsZ63a1g3ZTbGJm7Gs3wHi2jaYUsZrgCcHr2FHfOdVVqZKKh6TMCP9i6ePCidg7zEJcyAdaD6fpCBu3muX426yIYmUe6L6ehqy2GHKHXUsFuQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=U2ENgArB; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=U2ENgArB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com [IPv6:2607:f8b0:4864:20::1229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrnk356mvz3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 12:58:34 +1100 (AEDT)
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b7839816d1so3652992c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 17:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797645511; x=1798250311; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zv0t/rEUSfRPBSjVKrEvKhV8gbsnd9TKee+/qYfNMWU=;
        b=U2ENgArBUIyaG5LV/B5QhUBcup7Tv1zItaZhtoqzBdvoDa1gEaJNVEE+Qv4wcxFBNm
         ZUy75RqMz/SydHBB0s5fenl5+7rPrx5KLazcccH9/gFzArhYf9Q+Wfn8xITTmJuMAE8W
         mapEoSz4WkYMn40Y7DGyokbZ/GGIZfJXDVU+qDyGoZBrVOnL4IyXJlwSAKPMPR6f8XMf
         YkI7iSV/j+Li+Kqi95Zt21H7qGhksIjzk3EBq2mn2fPW0WOAmEs/vkthI9V4Jjblgo9U
         GNcQk5EFtCRfOEWsjoarISGUb3uTufQbNAhs9CUb1T5o+G4FyZDEHgLFoNCSGkJuytKg
         9jrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645511; x=1798250311;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zv0t/rEUSfRPBSjVKrEvKhV8gbsnd9TKee+/qYfNMWU=;
        b=1N+5rZ9pUmKzr6qNkMGMWDF0pTOCSs72CUTHov13NkKOULxMISo/Wc4g2Nmr34SPJS
         jHSs6jZSKbvVQaxo2ucEhH0DlmezmjLtDmN/dCoNu1v9QKrR9/MvGU44uLQVVHUeTQmr
         kf0lHKDtR/jDHivuyFgjPD0foUNh1PT3hh29Zn/FZqA500B9Nw1pn6Bh1QE899392kMs
         VfAlHn5Q1OG+kYOQ0G1r/e19DcCEAf0jUdGS23aKyqI+uEeJNTRur0b/LFy0ACribV/l
         CaEZvxqMHULGQIHX/scDRbc0flBUQopt4FWKDqalT3pkam7BZ55VNS84zb6QR7cBWQBB
         8kqQ==
X-Gm-Message-State: AB4q+uHT+/Gb59kkYpxhDwCMopJVdpt7E3eHDRYoEhY7xf+zkWCI+XYM
	DKCHYZ3JJW4rp5zXpI7J6X3b6Mn8XgddGvdFiL4Kq1hLQroXT91Za2VqAjB3Uvy15hX0OeqG92T
	Jv+R8KOi/SQ==
X-Gm-Gg: AZFdTZdpPDUyqDuSuq9duAhLt0mjPd21vZCQRfgdLuZ4oNVgRWczJ4IzTAsWauyGej/
	nH5P+woY2GRRXJeZYBm1llklT2lQ847bwdChNInrl1uRAADYzSeyxLiQvggo4WVe8ELxFw7ZYgw
	jrcLxzN9aVNIIkZSINnCOL7UG6AAoWsIUoALeDkDKXbiqAn/DOj4tOCQ+ztZPwKXP+6RBaZkfLa
	bWR816wulq8bBLpmuA2kJi9BLIhznTn8Fu10c2GM0tSzSoEiRmvrVTykI/KAqpfP6ThrGxakEfu
	sMRjfZsImdFcDx9htg/mpPkC2DSN6wbx7PizUEzejX5zI0lje2AEiCuFGDhUPLqUrVBVvmf3NnJ
	+7Ld0XKy6t/kyJkIizOW3OfvAVe2m6CTsK23af9cGizT7uofmVhlyweE64BkQks4eHo9pd/2lVK
	emV4tOZK7jUW0mz2rYJkk+p6ODT3iBUV+lVpQtl/EEQFEL5ik3xxMgduWsAO3uXW47Dz9Li4msi
	OxJPEiBKblBc6OgMUHIzeOu+8cSwxjyGoeNHtNsVckwwKUrEziJy1MYawBweVbIL0Wbta/uATuI
	+rMlZuC4i77JdTB0C3fA1AMfJZlh8UXHRLHT83v+lq131ZkOHj9iLm9xvhrNNCT3PzY6dNQazrp
	4IY7HQ2dKKLCihsgVlBZhVaVw2WwP2YU9oKd1lu1wWDDmd5L+EvqWE4MchiW7P1UtWPDgC/m+6s
	YEC6fxl2C8sAdolt8=
X-Received: by 2002:a05:7301:1e8f:b0:387:4867:8052 with SMTP id 5a478bee46e88-38a99ce1df1mr637543eec.0.1797645511460;
        Fri, 18 Dec 2026 17:58:31 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-6d56-c0c9-4f18-45ac.sta.dodo.net.au. [2403:4800:34cf:9200:6d56:c0c9:4f18:45ac])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm1356566eec.15.2026.12.18.17.58.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 17:58:31 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH] powerpc/pseries: Unregister the DTL before the VPA on CPU offline
Date: Sat, 19 Dec 2026 12:58:21 +1100
Message-ID: <20261219015821.56939-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pseries_cpu_offline_self() unregisters the SLB shadow buffer and the
VPA of the CPU, but not its dispatch trace log. A hypervisor refuses
H_VPA_DEREG_VPA while a DTL is registered: KVM and QEMU return
H_RESOURCE, and commit b1301797f303 ("powerpc/pseries: Fix kexec on
recent firmware versions") met the same on PowerVM. The return value
is not looked at, so on a CPU that has a DTL both stay registered, and
commit f6aa37c51ec0 ("powerpc/pseries: unregister VPA when hot
unplugging a CPU") has no effect there.

Printing the return value in a QEMU guest built with
VIRT_CPU_ACCOUNTING_NATIVE=y, which registers a DTL for every CPU at
boot, under KVM HV on a POWER9, as its three secondary CPUs are taken
offline (here by hibernation, before it takes the snapshot):

  cpu 1 dtl_enable_mask 2, H_VPA_DEREG_VPA returned -16
  cpu 2 dtl_enable_mask 2, H_VPA_DEREG_VPA returned -16
  cpu 3 dtl_enable_mask 2, H_VPA_DEREG_VPA returned -16

Unregister the DTL first, as pseries_kexec_cpu_down() does. With that
all three return 0, and the CPUs come back online as before:
vpa_init() registers the VPA and the DTL again.

A DTL that was registered through debugfs (dtl.c) on a kernel without
VIRT_CPU_ACCOUNTING_NATIVE used to survive the CPU going offline and
coming back, for the same reason the VPA did. It is now unregistered
with the rest, and has to be opened again.

Fixes: f6aa37c51ec0 ("powerpc/pseries: unregister VPA when hot unplugging a CPU")
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index c4f7348aa035..e5d534b027a2 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -70,6 +70,9 @@ static void pseries_cpu_offline_self(void)
 	else
 		xics_teardown_cpu();
 
+	/* The VPA cannot be unregistered while a DTL is registered */
+	if (get_lppaca()->dtl_enable_mask)
+		unregister_dtl(hwcpu);
 	unregister_slb_shadow(hwcpu);
 	unregister_vpa(hwcpu);
 	rtas_stop_self();

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.56.1


