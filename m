Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1D0606A32E
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 00:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lrz9pPIr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrlF55Y4mz3bWn;
	Sat, 19 Dec 2026 11:06:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797638809;
	cv=none; b=MpIMNA+pQB+kcAvj3WwTugY79qa9PJVh7Ed6+jECnkTcx7lELABvPZW4N8L2C7RGGAVjyFROzMYlNkVxX5pncUTZQ7jPq+YwZAFLREj7hJnmpun6wxe3P9Xh6xaB7m7P1apX3EgP+WYeWEYpIuAonS6Vk8uOARJ6o1/UGsIS6mgAngsyLTG/PVg02YMijpvz8CZDV6hGDbJPsBKg+3EUXdJ4wj/J+gKwbkk7Crfx3aOKHfYJQ+wSQg5/bA5gKRQvUUBNNj541oIeAUkWUO51yVWD5FlwNVTSwNZJHFTzKy0bSbN7GQ3m7kjLFM8/GAi9z1WTyH5TJxHythbuMSOeuA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797638809; c=relaxed/relaxed;
	bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=EMGJVhOcs0+NVbkTJqQFrqI1ekiuQfWfHiRXCogzC+2hAxzHGY+KfmjFiC8wpGUZJV5CIl/llqAj+NDZW8cR3OoyTvaPdXBXNtiirzU9QGcLJIpjVWUVzDba0jcQWNAaESYVTsJTDx1czu253viCsCIo901YDMrChxKBq1iwtawEr6SB9wvGXlvqvdujV7bw5zigNLQ2YBJWNHQ1dVfZLS+3gjLFZCc0CGHjE+S7f37DEhXKZ+kOhYMpcC1xkVh2t4v4nJwBWPlzbW+/2duM01mRy0tQH34C8Q7E083NnmTKw0XIzwnsEu7GFXEAyPsBjYPW6t7SXxlhjikcVHzTRQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lrz9pPIr; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=vipinsh@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lrz9pPIr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=vipinsh@google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com [IPv6:2607:f8b0:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrlF50cPvz3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 11:06:48 +1100 (AEDT)
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f048bc09d7so30145ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 16:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638806; x=1798243606; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=Lrz9pPIrgZ7XO2kTOjmM7n5i8ObBvK/6rOxdrEVmA7j4Feoz18K5FD+Kn+dEicAy/r
         /6zvukjqn/oz/5bidrIykt9YpUKeuq3J2ZeOPX0olR7n6+Dd1gN9/OQNGx20yDYkuCi+
         udNv9s+Vt/XznaWZK2IGLFIGeHt7LNeE2JmOboL65migKZ2Wmjh8RYgHbm4pWaBfkFZM
         kW6nG2hEw56eAqilPiRH2tsnG68AKwLfsCfwSfLrHX6hiUAT2hU9bPNtCiLGtwZLEqQi
         RzrWPLD6WnaZsEXkxtlc/TE5HnRcymfrGF+W9a1klGKvdeof4wwQafzPle4+7DPpLawp
         GipA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638806; x=1798243606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=XWuCC1PRDZLxfjYy5KjDUMxoxoPR2McaAcxXoTXuxuOGmTxeh1YuGcS925JjAB5yfq
         D6wXQ20jQBmdKNwNwTmUpE48/HrY3aZ6hl0czFHRrFEurvPUQEeTNb1Ntl9Qd+RDs4TW
         olyEx4iQot7ecOjwjccDMZ4TY38T/uB2uVe2sk4cUGLFSQvcZKaShjadgNetWr6drGnO
         XgoBlC9QVAHRD8MAw4/rQMdHlV2QP6c6PXcI9bl61ykeinAZaKESj04ePbdk3umtnI8C
         fkOXMXuFB/GI89Gj2IJjVrLm3/pf+QUBE65qXpLWpxe8BKD8BaNZlETyTO1CE05EfBou
         mttQ==
X-Forwarded-Encrypted: i=1; AL+hErFYW9nxcLWeZnrDlcwXPKcfORcD3Vs6Bx0hjZhEgEBnA/TceVlQZBYQLpOCGa/20SYDLSpfVN8uv8r8cfw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF2pNzeFASxldIkrBgj6UkSXDEgUllqyTZdjNn9PsVzz88Gt3cc
	lso+VkxOYJW4HSDDEKl1BrFx9DRL14b3tWwbsqZiHUTtjRbV7dcqn+EzhXv8JIYFwA==
X-Gm-Gg: AZFdTZe6inG1zfq7b6fn539RR4SAEZE6Mg2bhtF3JDgzg6asW6qMMewzSKaTe2wExnI
	aBqlWmsd2UCwD2mq4X+43vKwlpK/+Zoydu5ZKFjHoyZTf2Ou1blQyTCWCGajFG5wQJxXRDU0+Iq
	nbUUfecFo077fMfepoMVDdNp3LmD/+DT2nB3r+S0WrK3DnYwhipOR3HJcMymiB0XDP8RvElYRsA
	1Mz4XAmxiQId1Xe4liIzk6chX8bkEiEtVg5YJhFvtUI02hc02ZyUsDWZCfvXFfxR4HaGPsDnXpD
	dtZx5WFqdG0HR4UQtXOa8LKLrCuuTzpYIbwRmqthf3q/5eSxK2bUjDDUoAljXbt2+udXCgVh6Q/
	D7W1D2Tv0rOyFYTP48y4YcPjCeB97YGMXdXafInevRLJ6K035Vvr0vGw9mlnnO1mOQf7Aak8MoU
	quF/HedsTkwewMG2JrIqDjXT4sK8QQ6EPyjp/d1ti+LAa7R6XWLzg6u1LLYgtOc5EHYcPMkEyhN
	ehQhz09orySu95JVJWBsp430L27Fa3uSbWCHqMc2nlbXAJmjpmuM62mgryW4+Bl6SBc//5e9dn0
	0r2qkZQaoq55hi9Moo6RhDbKY8zgq97bH2MP9uDSHoIWaSw/m2pE8n2RXsrPU5uZrNDl9jNdt/M
	5wln5qEfhERI2
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966;
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>

