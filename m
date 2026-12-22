Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8AC606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 14:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=gvz3boDN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jty3G6VDnz2yk0;
	Wed, 23 Dec 2026 01:20:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::533"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797949258;
	cv=none; b=Zux5sbQ7koF0z9IkecZFea3+FaPcS1tzf9MSkZxFBsE8LD2T0vJbHPSRaI0jMO4/jt3Bh9SuQmyYxvkf4f14yHcIqmWUMUA1Z91/ci/p03XyGkBLxKEhJsOoR6N1hRYNiIkWoZn1UDtto4XjE3mbWyO7AzWsv8QFZLfOvqXB+YhD2AaBd1+7Agbqn+GcTL1VUJ+zOL1Qn6lBgKXa4nhzQxqt3EyfPPBL199+mcCbGI0hsZVldiTY73w82z7qJzSM/E7M+IDp23HnK4/MhsE0RReUi8ybfzF5iYyQSR3sGkGHt7xGF4gs/F9r1GJWpKxRXqXqb+ZgikKNmVQHR9N+Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797949258; c=relaxed/relaxed;
	bh=XWhNJysKX+kseMKiNncfBwPhsQ54jHKY47LYztI82HE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=GxpzmgGtDNeMS14idSdjU1+bOYo027/idhBoZ7jXiQAfhth35FsGNfxpQW1JwGjNJcPJ1k66Hne6KC9ncFYYfcoclcQAhMU+Y5tn7VVnxAe8ugzJrAICyAx8PigznucylFoknhvzz3G1tZoomodgOJu5MPwKBlGlaVBkB9+FaBOYBQWDL1q6egA5138H1+jdNJF1T9X22lPtqfnUDU9cfrxnXkTXZFkKQ2meAFHPsMQDC16gi8zKq23cibLw3Yp/Njmqxy+2kXXC0rzmYfEcZghRC34O3Ej49JMx6pft8e0cCRyasklxXV8dAvQT12GwFpGDTWRAY3+rBSwhjFKrOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=gvz3boDN; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=gvz3boDN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pg1-x533.google.com (mail-pg1-x533.google.com [IPv6:2607:f8b0:4864:20::533])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jty3F6T2kz2yjm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 01:20:57 +1100 (AEDT)
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so543545a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797949255; x=1798554055; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWhNJysKX+kseMKiNncfBwPhsQ54jHKY47LYztI82HE=;
        b=gvz3boDNLnoY7iTo1nWgB9wVPK2NN9wCtKefP0vAftqIs8A5fn97CL2c8k2QfAvyo2
         WlK/X5Nkkrcv/EM54wYzHt+x5UTl7eyldWnVTRdmO6MtAlEkgvGdOML++hD7sI/Kfcbn
         Yv/Tumfbk24Z5HksDx+AYco/UAcn/LojJBb2YZIN5Kd1MEUX2rumrbBvDW1BTuubLeOJ
         bOZKDjFOsDQtsHxlrD9hEPrx+3k53YF0MMmTLIDF794lWPOXotY1uVCJ7/J9pCXBpNHX
         s9HoXmN2opS/E/5HL1cY2rxR06QwlsqjJ9oca+oAFWdV/r2Xyh4kwb+7A6cLevb/EXWQ
         LVKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949255; x=1798554055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWhNJysKX+kseMKiNncfBwPhsQ54jHKY47LYztI82HE=;
        b=hkRkOof4u6UiKEQpuXzCiEjz9/k1gt8eakibo6azpotl/EcKZ87nwYukPvxjGq++Rs
         z30C0KzHg7yZ7CYtfBjKJ40KkmDzVNU+JD3iVEBP9Cf5Ub2ns49LBLQfS5eaAYBxNIe0
         8Ncfslu1IJbjyL5s3vP5SSPFXOiibvMp4Z2SwJkFvJvJbxGbj9b4U/864BqOSy0gqYJb
         5ydkxteBu+dLEEcq0cCfg97VWMwoB18MecJZE+CkyZAsVg4mKG2Ur87pdTe/aS0RbKmu
         c9NiWQjHXghKY1EFay4kztMWAvf5IYQ2LAwRAkFpAm2/Gu9+z/NDo6lPCy7A2U9VDKX9
         IfxQ==
X-Forwarded-Encrypted: i=1; AL+hErEvmFtpgfx1MuLGaNjLNYQRt15+3G02Sj9G20kbdWNMI4OcYp/eRjFzDIeAaOpgfxI1S2f27iuF91gG988=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHuRA051ReOfECo9wYD3Atd4DuIBGajh4mz8ljlzSOAgb34hGTV
	W96ao74dkPN4sMV2T36F8CJq3xxRketvxaCT0y32zzuT9DZYigw2eQefQr7LGGO8RV0=
X-Gm-Gg: AZFdTZfu0cpV1MX7t/eTNQlh0QmlGNqf5uba6K/w91qlUXEC8qiyvFDs1NuYGuJos/l
	X3TuS2IHNkyQEyfBprPaxuOEGo+7mtDq9ev8gHlPGsdf1ZhwxmkLPksWvS3bS9XfmzR6TftUG3i
	rkkZIHW7SfYjL3ciBsbStHOR8vAHfpStXEe+A9mpR6fWhINsq6dD7YFKksVs+jGjSTre+bLQlBp
	mxRdjrG2dO9R/fBxd9dMq/8DBXsx4A8bRBTnw8Lc35VJybi/S4xJ1/j1k+zmU+nf4wHv1kL301V
	0X0EIPe/Gwc3jFeiG35L6rb6FKEK3d9ZVSfXdJ1kGEh/iOsSkDLBIVMrAHKfoSrjaG86IMCMTUc
	9GufB7dpxC5Eo+bBkfjGYnRCaZRipt2jhmC/5hoXLAy+6XyiOpvTMftcaqizdO5DaKzIupu67Jh
	nV8vimsZ36dlepQkF4Q6KCIsf/98VQvuQ/EydLP4jjAiRtURo0uJoRt2cufffrGuYt3GaUzbfte
	9dglYpYJ/zxFSf0WIaD47RHKccuCZgJusGsTnmTQX3O05oKM9cca2aPCNYtmo3iV4vtDqBfWr9z
	NW4fu7vXyIw0oWkLYU2m/EgCscaGd36KGSI6EcfpfJtPJy7+lqlK0wjmBzMQC4H1OGmv82nA6jy
	+LazZ5o7yk0CJPg4FobdR2of1hVt8XNi/oSJAWtzPHZqsP1lsfwdYwKUX3BfyUT/HcXsIZpDDKP
	YGLQbsjDNps2yGnfo=
X-Received: by 2002:a05:6a21:2c17:b0:3f9:6c37:4b4a with SMTP id adf61e73a8af0-430dd41c94fmr2081314637.50.1797949255305;
        Tue, 22 Dec 2026 06:20:55 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce42ba555c7sm6496527a12.3.2026.12.22.06.20.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 06:20:54 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Wed, 23 Dec 2026 01:20:45 +1100
Message-ID: <20261222142045.21101-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
References: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, Arnd Bergmann wrote:
> The changes look good to me

Thanks for looking at this.

> Not sure about the reasoning here: EEH is only used on memcpy_fromio()
> but not the two write-only functions,

You're right, that sentence is wrong as written. Only memcpy_fromio()
goes through eeh_memcpy_fromio(), which looks at the last four bytes
read for all-ones. That check could wrap a generic copy as well, so EEH
is not a reason. I'll fix the message.

> and I'm don't see why powerpc would need an ieieo() here when the
> other architectures do not need any serialization.

Patch 2 removes the eieio between the reads for that reason. What this
series keeps is the mb() at each end of the block, and I kept it
because I could not convince myself that it can go, not because I know
that it is needed.

readl() and writel() here are "sync; load; twi; isync" and "sync;
store", so each accessor orders itself against what came before. With
the leading mb() gone, a writel() that tells a device to fill a buffer,
followed by memcpy_fromio() of that buffer, has nothing between the
store and the first load. I don't know whether that matters in
practice; someone who knows the architecture better than I do would
have to say. The trailing mb() looks redundant to me, since whatever
accessor comes next starts with a sync.

> The way these are defined they are only meant for memory behind MMIO
> windows, not for registers,

That is the other thing I was wary of. lite5200_pm.c and fsl_lbc.c call
_memcpy_fromio()/_memcpy_toio() directly to save and restore blocks of
registers. fman clears registers with memset_io(), and ocxl reads an
AFU's global MMIO area with memcpy_fromio().

If the powerpc maintainers think the mb() can go, I'm happy to move
powerpc to lib/iomem_copy.c, keeping the EEH check on reads and
converting those two callers. I would rather do that as a follow-up
than in this patch, which only changes the access width. Or would you
prefer the conversion instead of this?

Trung

